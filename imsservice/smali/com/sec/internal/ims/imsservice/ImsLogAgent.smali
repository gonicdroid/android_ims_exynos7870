.class public Lcom/sec/internal/ims/imsservice/ImsLogAgent;
.super Landroid/content/ContentProvider;
.source "ImsLogAgent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;,
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_REQC;,
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;,
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;,
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;,
        Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_FRSN;
    }
.end annotation


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.sec.imsservice.log"

.field public static final COMMON_KEY_MNO_NAME:Ljava/lang/String; = "MNON"

.field public static final COMMON_KEY_OMC_NW_CODE:Ljava/lang/String; = "OMNW"

.field public static final COMMON_KEY_PLMN:Ljava/lang/String; = "PLMN"

.field public static final COMMON_KEY_SIM_SLOT:Ljava/lang/String; = "SLOT"

.field public static final COMMON_KEY_SPEC_REVISION:Ljava/lang/String; = "SREV"

.field public static final COMMON_KEY_VIDEO_SETTINGS:Ljava/lang/String; = "VILS"

.field public static final COMMON_KEY_VOLTE_SETTINGS:Ljava/lang/String; = "VLTS"

.field private static final COMPONENT_ID:Ljava/lang/String; = "Telephony"

.field public static final CS_CALL_EMERGENCY:I = 0x3

.field public static final CS_CALL_VOICE:I = 0x1

.field public static final CS_STATE_INCOMING:I = 0x2

.field public static final CS_STATE_OUTGOING:I = 0x1

.field public static final DIMS_FEATURE_ACTIVE:I = 0x2

.field public static final DIMS_FEATURE_AVAILABLE:I = 0x1

.field public static final DIMS_FEATURE_DISABLED:I = 0x0

.field public static final DMUI_KEY_CALLER_INFO:Ljava/lang/String; = "USRC"

.field public static final DMUI_KEY_SETTING_TYPE:Ljava/lang/String; = "DMST"

.field private static final DMUI_LOCK:Ljava/lang/Object;

.field public static final DOWNGRADE_BY_CAMERAFAIL:I = 0x3

.field public static final DOWNGRADE_BY_RTPTIMEOUT:I = 0x2

.field public static final DOWNGRADE_BY_USER:I = 0x1

.field public static final DOWNGRADE_NONE:I = 0x0

.field public static final DRCS_KEY_MAAP_FT_MO_SUCCESS:Ljava/lang/String; = "MFOS"

.field public static final DRCS_KEY_MAAP_GLS_MO_SUCCESS:Ljava/lang/String; = "MGOS"

.field public static final DRCS_KEY_MAAP_IM_MO_SUCCESS:Ljava/lang/String; = "MIOS"

.field public static final DRCS_KEY_MAAP_MO_FAIL:Ljava/lang/String; = "MPOF"

.field public static final DRCS_KEY_MAAP_MO_FAIL_NETWORK:Ljava/lang/String; = "MOFN"

.field public static final DRCS_KEY_MAAP_MO_FAIL_TERMINAL:Ljava/lang/String; = "MOFT"

.field public static final DRCS_KEY_MAAP_MO_SUCCESS:Ljava/lang/String; = "MPOS"

.field public static final DRCS_KEY_MAAP_MT:Ljava/lang/String; = "MPMT"

.field public static final DRCS_KEY_MAAP_SLM_MO_SUCCESS:Ljava/lang/String; = "MSOS"

.field public static final DRCS_KEY_RCS_EC_MO_SUCCESS:Ljava/lang/String; = "REOS"

.field public static final DRCS_KEY_RCS_FT_MO_SUCCESS:Ljava/lang/String; = "RFOS"

.field public static final DRCS_KEY_RCS_GLS_MO_SUCCESS:Ljava/lang/String; = "RGOS"

.field public static final DRCS_KEY_RCS_IM_MO_SUCCESS:Ljava/lang/String; = "RIOS"

.field public static final DRCS_KEY_RCS_MO_FAIL:Ljava/lang/String; = "RCOF"

.field public static final DRCS_KEY_RCS_MO_FAIL_NETWORK:Ljava/lang/String; = "ROFN"

.field public static final DRCS_KEY_RCS_MO_FAIL_TERMINAL:Ljava/lang/String; = "ROFT"

.field public static final DRCS_KEY_RCS_MO_SUCCESS:Ljava/lang/String; = "RCOS"

.field public static final DRCS_KEY_RCS_MT:Ljava/lang/String; = "RCMT"

.field public static final DRCS_KEY_RCS_REGI_STATUS:Ljava/lang/String; = "RCRS"

.field public static final DRCS_KEY_RCS_SLM_MO_SUCCESS:Ljava/lang/String; = "RSOS"

.field private static final DRCS_KEY_RCS_USER_SETTING:Ljava/lang/String; = "RUSS"

.field public static final DRCS_KEY_SMS_FALLBACK:Ljava/lang/String; = "SMFB"

.field private static final DRCS_LOCK:Ljava/lang/Object;

.field public static final DRPT_KEY_CSCALL_END_FAIL_COUNT:Ljava/lang/String; = "CEFC"

.field public static final DRPT_KEY_CSCALL_END_TOTAL_COUNT:Ljava/lang/String; = "CETC"

.field public static final DRPT_KEY_CSCALL_INCOMING_FAIL:Ljava/lang/String; = "CSMT"

.field public static final DRPT_KEY_CSCALL_OUTGOING_FAIL:Ljava/lang/String; = "CSMO"

.field public static final DRPT_KEY_CSFB_COUNT:Ljava/lang/String; = "CFCT"

.field public static final DRPT_KEY_DOWNGRADE_TO_VOICE_COUNT:Ljava/lang/String; = "DWCT"

.field public static final DRPT_KEY_DUAL_IMS_ACTIVE:Ljava/lang/String; = "DIMS"

.field public static final DRPT_KEY_EXPERIENCE_AUDIO_CONFERENCE_COUNT:Ljava/lang/String; = "EXAC"

.field public static final DRPT_KEY_EXPERIENCE_EMERGENCY_COUNT:Ljava/lang/String; = "EXEM"

.field public static final DRPT_KEY_EXPERIENCE_RTT_COUNT:Ljava/lang/String; = "EXRT"

.field public static final DRPT_KEY_EXPERIENCE_TOTAL_COUNT:Ljava/lang/String; = "EXTC"

.field public static final DRPT_KEY_EXPERIENCE_TTY_COUNT:Ljava/lang/String; = "EXTY"

.field public static final DRPT_KEY_EXPERIENCE_VIDEO_CONFERENCE_COUNT:Ljava/lang/String; = "EXVC"

.field public static final DRPT_KEY_EXPERIENCE_VIDEO_COUNT:Ljava/lang/String; = "EXVI"

.field public static final DRPT_KEY_EXPERIENCE_VOICE_COUNT:Ljava/lang/String; = "EXVO"

.field public static final DRPT_KEY_JANSKY_LOGIN_COUNT:Ljava/lang/String; = "JALC"

.field public static final DRPT_KEY_MULTIDEVICE_JANSKY_COUNT:Ljava/lang/String; = "MDJK"

.field public static final DRPT_KEY_MULTIDEVICE_MEP_COUNT:Ljava/lang/String; = "MDMP"

.field public static final DRPT_KEY_MULTIDEVICE_SOFTPHONE_COUNT:Ljava/lang/String; = "MDSF"

.field public static final DRPT_KEY_MULTIDEVICE_TOTAL_COUNT:Ljava/lang/String; = "MDTC"

.field public static final DRPT_KEY_OMADM_UPDATE_COUNT:Ljava/lang/String; = "DMUC"

.field public static final DRPT_KEY_SIM_MOBILITY_ENABLED:Ljava/lang/String; = "SMMO"

.field public static final DRPT_KEY_SMK_VERSION:Ljava/lang/String; = "SMKV"

.field public static final DRPT_KEY_SRVCC_COUNT:Ljava/lang/String; = "SRCT"

.field public static final DRPT_KEY_UPGRADE_TO_VIDEO_COUNT:Ljava/lang/String; = "UPCT"

.field public static final DRPT_KEY_VOLTE_END_EMERGENCY_COUNT:Ljava/lang/String; = "VEEM"

.field public static final DRPT_KEY_VOLTE_END_FAIL_COUNT:Ljava/lang/String; = "VEFC"

.field public static final DRPT_KEY_VOLTE_END_TOTAL_COUNT:Ljava/lang/String; = "VETC"

.field public static final DRPT_KEY_VOLTE_END_VIDEO_COUNT:Ljava/lang/String; = "VEVI"

.field public static final DRPT_KEY_VOLTE_END_VOICE_COUNT:Ljava/lang/String; = "VEVO"

.field public static final DRPT_KEY_VOLTE_INCOMING_FAIL:Ljava/lang/String; = "PSMT"

.field public static final DRPT_KEY_VOLTE_OUTGOING_FAIL:Ljava/lang/String; = "PSMO"

.field public static final DRPT_KEY_VOLTE_START_EMERGENCY_COUNT:Ljava/lang/String; = "VSEM"

.field public static final DRPT_KEY_VOLTE_START_TOTAL_COUNT:Ljava/lang/String; = "VSTC"

.field public static final DRPT_KEY_VOLTE_START_VIDEO_COUNT:Ljava/lang/String; = "VSVI"

.field public static final DRPT_KEY_VOLTE_START_VOICE_COUNT:Ljava/lang/String; = "VSVO"

.field public static final DRPT_KEY_VOWIFI_ENABLE_SETTINGS:Ljava/lang/String; = "VWES"

.field public static final DRPT_KEY_VOWIFI_END_EMERGENCY_COUNT:Ljava/lang/String; = "WEEM"

.field public static final DRPT_KEY_VOWIFI_END_FAIL_COUNT:Ljava/lang/String; = "WEFC"

.field public static final DRPT_KEY_VOWIFI_END_TOTAL_COUNT:Ljava/lang/String; = "WETC"

.field public static final DRPT_KEY_VOWIFI_END_VIDEO_COUNT:Ljava/lang/String; = "WEVI"

.field public static final DRPT_KEY_VOWIFI_END_VOICE_COUNT:Ljava/lang/String; = "WEVO"

.field public static final DRPT_KEY_VOWIFI_INCOMING_FAIL:Ljava/lang/String; = "VWMT"

.field public static final DRPT_KEY_VOWIFI_OUTGOING_FAIL:Ljava/lang/String; = "VWMO"

.field public static final DRPT_KEY_VOWIFI_PREF_SETTINGS:Ljava/lang/String; = "VWPS"

.field public static final DRPT_KEY_VOWIFI_START_EMERGENCY_COUNT:Ljava/lang/String; = "WSEM"

.field public static final DRPT_KEY_VOWIFI_START_TOTAL_COUNT:Ljava/lang/String; = "WSTC"

.field public static final DRPT_KEY_VOWIFI_START_VIDEO_COUNT:Ljava/lang/String; = "WSVI"

.field public static final DRPT_KEY_VOWIFI_START_VOICE_COUNT:Ljava/lang/String; = "WSVO"

.field private static final DRPT_LOCK:Ljava/lang/Object;

.field private static final EVENT_SCHEDULE_DAILY_REPORT:I = 0x1

.field private static final EVENT_SEND_DAILY_REPORT:I = 0x2

.field public static final EXTERNAL_FEATURE_CEND:I = 0x0

.field public static final EXTERNAL_FEATURE_DROP:I = 0x1

.field public static final FEATURE_DMUI:Ljava/lang/String; = "DMUI"

.field public static final FEATURE_DRCS:Ljava/lang/String; = "DRCS"

.field public static final FEATURE_DRPT:Ljava/lang/String; = "DRPT"

.field public static final FEATURE_PSCI:Ljava/lang/String; = "PSCI"

.field public static final FEATURE_REGI:Ljava/lang/String; = "REGI"

.field public static final FEATURE_SIMI:Ljava/lang/String; = "SIMI"

.field public static final FEATURE_UNKNOWN:Ljava/lang/String; = "UNKNOWN"

.field private static final INTENT_ACTION_BIG_DATA_INFO:Ljava/lang/String; = "com.samsung.intent.action.BIG_DATA_INFO"

.field public static final INTENT_ACTION_DAILY_REPORT_EXPIRED:Ljava/lang/String; = "com.sec.imsservice.ACTION_DAILY_REPORT_EXPIRED"

.field private static final JANSKY_DATA:Ljava/lang/String; = "jansky_data"

.field private static final JANSKY_DATA_LOGIN:Ljava/lang/String; = "jansky_data_login"

.field public static final KEY_FEATURE:Ljava/lang/String; = "feature"

.field public static final KEY_NEXT_DRPT_SCHEDULE:Ljava/lang/String; = "next_drpt_schedule"

.field public static final KEY_OVERWRITE_MODE:Ljava/lang/String; = "overwrite_mode"

.field public static final KEY_SEND_MODE:Ljava/lang/String; = "send_mode"

.field public static final LOG_TAG:Ljava/lang/String;

.field public static final MAX_INT:I = 0xf423f

.field public static final OVERWRITE_MODE_ADD:I = 0x1

.field public static final OVERWRITE_MODE_REPLACE:I = 0x0

.field public static final OVERWRITE_MODE_REPLACE_IF_BIGGER:I = 0x2

.field private static final PERIOD_OF_DAILY_REPORT:I = 0x5265c00

.field public static final PSCI_KEY_CALL_BEARER:Ljava/lang/String; = "PSCS"

.field public static final PSCI_KEY_CALL_DOWNGRADE:Ljava/lang/String; = "DWGD"

.field public static final PSCI_KEY_CALL_STATE:Ljava/lang/String; = "STAT"

.field public static final PSCI_KEY_CALL_TIME:Ljava/lang/String; = "CTME"

.field public static final PSCI_KEY_CALL_TYPE:Ljava/lang/String; = "TYPE"

.field public static final PSCI_KEY_DATA_ROAMING:Ljava/lang/String; = "ROAM"

.field public static final PSCI_KEY_EPDG_STATUS:Ljava/lang/String; = "EPDG"

.field public static final PSCI_KEY_FAIL_CODE:Ljava/lang/String; = "FLCD"

.field public static final PSCI_KEY_MO_MT:Ljava/lang/String; = "MOMT"

.field public static final PSCI_KEY_PARTICIPANT_NUMBER:Ljava/lang/String; = "PARN"

.field public static final PSCI_KEY_REMOTE_INFO:Ljava/lang/String; = "REIF"

.field public static final PSCI_KEY_SIP_FLOW:Ljava/lang/String; = "SPFW"

.field private static final PSCI_LOCK:Ljava/lang/Object;

.field public static final REGI_KEY_DATA_RAT_TYPE:Ljava/lang/String; = "DRAT"

.field public static final REGI_KEY_DATA_ROAMING:Ljava/lang/String; = "ROAM"

.field public static final REGI_KEY_FAIL_COUNT:Ljava/lang/String; = "FALC"

.field public static final REGI_KEY_FAIL_REASON:Ljava/lang/String; = "FRSN"

.field public static final REGI_KEY_PANI_PREFIX:Ljava/lang/String; = "PNPR"

.field public static final REGI_KEY_PCSCF_ORDINAL:Ljava/lang/String; = "PCOD"

.field public static final REGI_KEY_PDN_TYPE:Ljava/lang/String; = "PDTY"

.field public static final REGI_KEY_REQUEST_CODE:Ljava/lang/String; = "REQC"

.field public static final REGI_KEY_SERVICE_SET_ALL:Ljava/lang/String; = "SVCA"

.field public static final REGI_KEY_SERVICE_SET_REGISTERED:Ljava/lang/String; = "SVCR"

.field public static final REGI_KEY_SIGNAL_STRENGTH:Ljava/lang/String; = "SIGS"

.field private static final REGI_LOCK:Ljava/lang/Object;

.field public static final SEND_MODE_INSTANT:I = 0x0

.field public static final SEND_MODE_PENDING:I = 0x1

.field public static final SIMI_KEY_EVENT_TYPE:Ljava/lang/String; = "EVTT"

.field public static final SIMI_KEY_GID1:Ljava/lang/String; = "GID1"

.field public static final SIMI_KEY_ISIM_EXISTS:Ljava/lang/String; = "ISIM"

.field public static final SIMI_KEY_ISIM_VALIDITY:Ljava/lang/String; = "ISVL"

.field public static final SIMI_KEY_SIM_VALIDITY:Ljava/lang/String; = "SMVL"

.field public static final SIMI_KEY_SUBSCRIPTION_ID:Ljava/lang/String; = "SCID"

.field private static final SIMI_LOCK:Ljava/lang/Object;

.field public static final SMMO_FEATURE_DISABLED:I = 0x0

.field public static final SMMO_FEATURE_ENABLED:I = 0x1

.field public static final SMMO_MOBILITY_AVAILABLE:I = 0x4

.field public static final SMMO_MOBILITY_STATUS:I = 0x2

.field public static final SPEC_VERSION:I = 0xf

.field private static final UNKNOWN_LOCK:Ljava/lang/Object;

.field public static final URI_DRPT:Landroid/net/Uri;

.field private static final URI_TYPE_SEND_LOG:I = 0x1

.field private static mContext:Landroid/content/Context;

.field private static mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private static final sCommonHeader:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field public static final sRegiCountKey:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mDailyReportExpiry:Landroid/app/PendingIntent;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 58
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    .line 83
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->UNKNOWN_LOCK:Ljava/lang/Object;

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->REGI_LOCK:Ljava/lang/Object;

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->PSCI_LOCK:Ljava/lang/Object;

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->SIMI_LOCK:Ljava/lang/Object;

    .line 87
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DMUI_LOCK:Ljava/lang/Object;

    .line 88
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DRPT_LOCK:Ljava/lang/Object;

    .line 89
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DRCS_LOCK:Ljava/lang/Object;

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    .line 201
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGS4"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGSL"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGSW"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGF4"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGFL"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RGFW"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRS4"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRSL"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRSW"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRF4"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRFL"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sRegiCountKey:Ljava/util/List;

    const-string v1, "RRFW"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    const-string v0, "content://com.sec.imsservice.log/log/drpt"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->URI_DRPT:Landroid/net/Uri;

    .line 592
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    .line 593
    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 595
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    .line 596
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sUriMatcher:Landroid/content/UriMatcher;

    .line 600
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sUriMatcher:Landroid/content/UriMatcher;

    const/4 v1, 0x1

    const-string v2, "com.sec.imsservice.log"

    const-string/jumbo v3, "send/*"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 602
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 604
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/imsservice/ImsLogAgent;IILjava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsLogAgent;
    .param p1, "x1"    # I
    .param p2, "x2"    # I
    .param p3, "x3"    # Ljava/lang/String;

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->onCsCallInfoReceived(IILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/ImsLogAgent;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    .line 57
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->onDailyReport()V

    return-void
.end method

.method static synthetic access$200(I)V
    .locals 0
    .param p0, "x0"    # I

    .line 57
    invoke-static {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->setJanskyLoginReport(I)V

    return-void
.end method

.method public static convertServiceSetToHex(Ljava/util/Set;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 1284
    .local p0, "svc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/4 v0, 0x0

    .line 1286
    .local v0, "rtn":I
    invoke-static {p0}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1287
    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->intToHexStr(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1290
    :cond_0
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getVoLteServiceList()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v0

    move v0, v3

    .end local v0    # "rtn":I
    .local v4, "rtn":I
    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v5, v1, v0

    .line 1291
    .local v5, "volteSvc":Ljava/lang/String;
    invoke-interface {p0, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1292
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->fromService(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->getValue()I

    move-result v6

    or-int/2addr v4, v6

    .line 1290
    .end local v5    # "volteSvc":Ljava/lang/String;
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1296
    :cond_2
    invoke-static {}, Lcom/sec/ims/settings/ImsProfile;->getRcsServiceList()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_1
    if-ge v3, v1, :cond_4

    aget-object v2, v0, v3

    .line 1297
    .local v2, "rcsSvc":Ljava/lang/String;
    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1298
    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->fromService(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PROFILE;->getValue()I

    move-result v5

    or-int/2addr v4, v5

    .line 1296
    .end local v2    # "rcsSvc":Ljava/lang/String;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1302
    :cond_4
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->intToHexStr(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getCommonHeader(I)Landroid/content/ContentValues;
    .locals 9
    .param p1, "phoneId"    # I

    .line 1126
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ContentValues;

    .line 1127
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-nez v1, :cond_6

    .line 1128
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    const-string/jumbo v3, "previous_common_header"

    invoke-static {p1, v1, v3, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1131
    .local v1, "prevCommonHeader":Landroid/content/SharedPreferences;
    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1132
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1133
    .local v4, "key":Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 1134
    .local v5, "obj":Ljava/lang/Object;
    instance-of v6, v5, Ljava/lang/Integer;

    if-eqz v6, :cond_0

    .line 1135
    move-object v6, v5

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_1

    .line 1136
    :cond_0
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 1137
    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1138
    :cond_1
    instance-of v6, v5, Ljava/lang/Long;

    if-eqz v6, :cond_2

    .line 1139
    move-object v6, v5

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_1

    .line 1141
    :cond_2
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getCommonHeader: ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] has wrong data type!"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1143
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v4    # "key":Ljava/lang/String;
    .end local v5    # "obj":Ljava/lang/Object;
    :goto_1
    goto :goto_0

    .line 1145
    :cond_3
    const-string v2, "SREV"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1146
    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1149
    :cond_4
    const-string v2, "OMNW"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 1150
    invoke-static {p1}, Lcom/sec/internal/ims/util/OmcCode;->getNWCode(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1153
    :cond_5
    const-string v2, "SLOT"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 1154
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1158
    .end local v1    # "prevCommonHeader":Landroid/content/SharedPreferences;
    :cond_6
    return-object v0
.end method

.method public static getEventType(Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;ZZ)I
    .locals 3
    .param p0, "lastState"    # Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;
    .param p1, "isRefresh"    # Z
    .param p2, "isSameMno"    # Z

    .line 1211
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->ordinal()I

    move-result v0

    .line 1212
    .local v0, "eventType":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$2;->$SwitchMap$com$sec$internal$ims$imsservice$SimManager$SIM_STATE:[I

    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/SimManager$SIM_STATE;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 1222
    :cond_0
    if-eqz p2, :cond_1

    .line 1223
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->RE_INSERT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1225
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->HOT_SWAP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1214
    :cond_2
    if-eqz p1, :cond_3

    .line 1215
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->REFRESH:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1217
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->BOOT_UP:Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$SIMI_EVTT;->ordinal()I

    move-result v0

    .line 1219
    nop

    .line 1229
    :goto_0
    return v0
.end method

.method private final declared-synchronized getFeatureLock(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .param p1, "feature"    # Ljava/lang/String;

    monitor-enter p0

    .line 794
    :try_start_0
    const-string v0, "REGI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 795
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->REGI_LOCK:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 796
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ImsLogAgent;
    :cond_0
    :try_start_1
    const-string v0, "PSCI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 797
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->PSCI_LOCK:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 798
    :cond_1
    :try_start_2
    const-string v0, "SIMI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 799
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->SIMI_LOCK:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 800
    :cond_2
    :try_start_3
    const-string v0, "DMUI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 801
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DMUI_LOCK:Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 802
    :cond_3
    :try_start_4
    const-string v0, "DRPT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 803
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DRPT_LOCK:Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 804
    :cond_4
    :try_start_5
    const-string v0, "DRCS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 805
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->DRCS_LOCK:Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    .line 807
    :cond_5
    :try_start_6
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->UNKNOWN_LOCK:Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object v0

    .line 793
    .end local p1    # "feature":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private final declared-synchronized getFeatureName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p1, "feature"    # Ljava/lang/String;

    monitor-enter p0

    .line 776
    :try_start_0
    const-string v0, "REGI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 777
    const-string v0, "REGI"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 778
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/ImsLogAgent;
    :cond_0
    :try_start_1
    const-string v0, "PSCI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 779
    const-string v0, "PSCI"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 780
    :cond_1
    :try_start_2
    const-string v0, "SIMI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 781
    const-string v0, "SIMI"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 782
    :cond_2
    :try_start_3
    const-string v0, "DMUI"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 783
    const-string v0, "DMUI"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 784
    :cond_3
    :try_start_4
    const-string v0, "DRPT"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 785
    const-string v0, "DRPT"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v0

    .line 786
    :cond_4
    :try_start_5
    const-string v0, "DRCS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 787
    const-string v0, "DRCS"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-object v0

    .line 789
    :cond_5
    :try_start_6
    const-string v0, "UNKNOWN"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit p0

    return-object v0

    .line 775
    .end local p1    # "feature":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static getPaniPrefix(Ljava/lang/String;)I
    .locals 2
    .param p0, "pani"    # Ljava/lang/String;

    .line 1261
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UNKNOWN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    .line 1262
    .local v0, "rtn":I
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1263
    return v0

    .line 1266
    :cond_0
    const-string v1, "3GPP-GERAN;cgi-3gpp="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1267
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EDGE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1268
    :cond_1
    const-string v1, "3GPP2-1X-HRPD;ci-3gpp2="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1269
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->EHRPD:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1270
    :cond_2
    const-string v1, "3GPP-UTRAN-FDD;utran-cell-id-3gpp="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1271
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->UMTS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1272
    :cond_3
    const-string v1, "3GPP-E-UTRAN-FDD;utran-cell-id-3gpp="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1273
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->LTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1274
    :cond_4
    const-string v1, "3GPP-E-UTRAN-TDD;utran-cell-id-3gpp="

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1275
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->TDLTE:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    goto :goto_0

    .line 1276
    :cond_5
    const-string v1, "IEEE-802.11"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1277
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->IWLAN:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PNPR;->ordinal()I

    move-result v0

    .line 1280
    :cond_6
    :goto_0
    return v0
.end method

.method public static getPdnType(Ljava/lang/String;)I
    .locals 6
    .param p0, "pdn"    # Ljava/lang/String;

    .line 1237
    const/4 v0, 0x0

    .line 1239
    .local v0, "rtn":I
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "emergency"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_1

    :sswitch_1
    const-string v1, "default"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "internet"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_1

    :sswitch_3
    const-string/jumbo v1, "wifi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v4

    goto :goto_1

    :sswitch_4
    const-string v1, "ims"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v5

    goto :goto_1

    :goto_0
    const/4 v1, -0x1

    :goto_1
    if-eqz v1, :cond_5

    if-eq v1, v5, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    goto :goto_2

    .line 1253
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->EMERGENCY:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->ordinal()I

    move-result v0

    goto :goto_2

    .line 1250
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->INTERNET:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->ordinal()I

    move-result v0

    .line 1251
    goto :goto_2

    .line 1247
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->WIFI:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->ordinal()I

    move-result v0

    .line 1248
    goto :goto_2

    .line 1244
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->IMS:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->ordinal()I

    move-result v0

    .line 1245
    goto :goto_2

    .line 1241
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->DEFAULT:Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$REGI_PDTY;->ordinal()I

    move-result v0

    .line 1242
    nop

    .line 1257
    :goto_2
    return v0

    :sswitch_data_0
    .sparse-switch
        0x197cf -> :sswitch_4
        0x37af15 -> :sswitch_3
        0x21ffc741 -> :sswitch_2
        0x5c13d641 -> :sswitch_1
        0x6118c591 -> :sswitch_0
    .end sparse-switch
.end method

.method private getPeriodForDailyReport()I
    .locals 2

    .line 767
    const-string/jumbo v0, "persist.ims.debug.period.dr"

    const v1, 0x5265c00

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 769
    .local v0, "period":I
    if-gtz v0, :cond_0

    .line 770
    const v0, 0x5265c00

    .line 772
    :cond_0
    return v0
.end method

.method public static intToHexStr(I)Ljava/lang/String;
    .locals 1
    .param p0, "num"    # I

    .line 1045
    const/16 v0, 0x8

    invoke-static {v0, p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->intToHexStr(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static intToHexStr(II)Ljava/lang/String;
    .locals 4
    .param p0, "digit"    # I
    .param p1, "num"    # I

    .line 1049
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0x%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "s"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 1050
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 1049
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1050
    const/16 v1, 0x20

    const/16 v2, 0x30

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 1049
    return-object v0
.end method

.method public static logAndAdd(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    .param p0, "ctx"    # Landroid/content/Context;
    .param p1, "log"    # Ljava/lang/String;

    .line 1306
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    if-nez v0, :cond_1

    .line 1307
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    monitor-enter v0

    .line 1308
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    if-nez v1, :cond_0

    .line 1309
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const/16 v3, 0xc8

    invoke-direct {v1, p0, v2, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 1311
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 1314
    :cond_1
    :goto_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1315
    return-void
.end method

.method private normalizeLog(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4
    .param p1, "log"    # Lorg/json/JSONObject;

    .line 1034
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1035
    .local v0, "rtn":Ljava/lang/String;
    const-string v1, ""

    const-string v2, "\\{"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\}"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    const-string v3, "^"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1037
    return-object v0
.end method

.method private onCsCallInfoReceived(IILjava/lang/String;)V
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "feature"    # I
    .param p3, "data"    # Ljava/lang/String;

    .line 1321
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v3, :cond_0

    if-eq v3, v0, :cond_0

    .line 1322
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onCsCallInfoReceived : ignore except CEND/DROP! received: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1323
    return-void

    .line 1326
    :cond_0
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    return-void

    .line 1327
    :cond_1
    const-string v5, "\""

    const-string v6, ""

    move-object/from16 v7, p3

    invoke-virtual {v7, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 1328
    .local v5, "bigDataInfo":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onCsCallInfoReceived: remove quotes ["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 1331
    .local v6, "tparse":[Ljava/lang/String;
    const/4 v8, -0x1

    .line 1332
    .local v8, "callType":I
    const/4 v9, -0x1

    .line 1333
    .local v9, "callState":I
    const/4 v10, -0x1

    .line 1335
    .local v10, "callDropEvent":I
    array-length v11, v6

    if-ge v11, v0, :cond_2

    .line 1336
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const-string v4, "onCsCallInfoReceived: No data"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1337
    return-void

    .line 1341
    :cond_2
    const/4 v11, 0x0

    move v12, v11

    .local v12, "i":I
    :goto_0
    :try_start_0
    array-length v13, v6

    if-ge v12, v13, :cond_6

    .line 1342
    aget-object v13, v6, v12

    const-string v14, "Ctyp"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v14, ":"

    if-eqz v13, :cond_3

    .line 1343
    :try_start_1
    aget-object v13, v6, v12

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    aget-object v13, v13, v0

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    move v8, v13

    goto :goto_1

    .line 1344
    :cond_3
    aget-object v13, v6, v12

    const-string v15, "Csta"

    invoke-virtual {v13, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_4

    .line 1345
    aget-object v13, v6, v12

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    aget-object v13, v13, v0

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    move v9, v13

    goto :goto_1

    .line 1346
    :cond_4
    aget-object v13, v6, v12

    const-string v15, "Etyp"

    invoke-virtual {v13, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 1347
    aget-object v13, v6, v12

    invoke-virtual {v13, v14}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    aget-object v13, v13, v0

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    move v10, v13

    .line 1341
    :cond_5
    :goto_1
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 1353
    .end local v12    # "i":I
    :cond_6
    nop

    .line 1355
    if-lt v8, v0, :cond_b

    const/4 v12, 0x3

    if-gt v8, v12, :cond_b

    .line 1358
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 1359
    .local v13, "csDRTP":Landroid/content/ContentValues;
    new-instance v14, Landroid/content/ContentValues;

    invoke-direct {v14}, Landroid/content/ContentValues;-><init>()V

    .line 1361
    .local v14, "csPSCI":Landroid/content/ContentValues;
    if-ne v3, v0, :cond_a

    .line 1368
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v11, "PSCS"

    invoke-virtual {v14, v11, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1369
    const-string v11, "TYPE"

    if-ne v8, v12, :cond_7

    .line 1370
    const/4 v15, 0x7

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v14, v11, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2

    .line 1372
    :cond_7
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v14, v11, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1375
    :goto_2
    const-string v11, "STAT"

    if-ne v9, v0, :cond_8

    .line 1376
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v14, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1377
    const-string v11, "CSMO"

    invoke-virtual {v13, v11, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 1378
    :cond_8
    const/4 v12, 0x2

    if-ne v9, v12, :cond_9

    .line 1379
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v14, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1380
    const-string v11, "CSMT"

    invoke-virtual {v13, v11, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_3

    .line 1382
    :cond_9
    const/4 v12, 0x5

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v14, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1384
    :goto_3
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "FLCD"

    invoke-virtual {v14, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1387
    const-string v11, "PSCI"

    const/4 v12, 0x0

    invoke-direct {v1, v2, v11, v14, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogs(ILjava/lang/String;Landroid/content/ContentValues;I)Z

    .line 1388
    sget-object v12, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v2, v12, v11}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->requestToSendStoredLog(ILandroid/content/Context;Ljava/lang/String;)V

    .line 1389
    sget-object v11, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "onCsCallInfoReceived: send PSCI: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1392
    const-string v11, "CEFC"

    invoke-virtual {v13, v11, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1396
    :cond_a
    const-string v11, "CETC"

    invoke-virtual {v13, v11, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1397
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onCsCallInfoReceived: storeLogs: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1398
    const-string v4, "DRPT"

    invoke-direct {v1, v2, v4, v13, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogs(ILjava/lang/String;Landroid/content/ContentValues;I)Z

    .line 1400
    .end local v13    # "csDRTP":Landroid/content/ContentValues;
    .end local v14    # "csPSCI":Landroid/content/ContentValues;
    :cond_b
    return-void

    .line 1350
    :catch_0
    move-exception v0

    .line 1351
    .local v0, "e":Ljava/lang/NumberFormatException;
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onCsCallInfoReceived: NumberFormatException! "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1352
    return-void
.end method

.method private onDailyReport()V
    .locals 4

    .line 740
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDailyReport"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 742
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mDailyReportExpiry:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 743
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/AlarmTimer;->stop(Landroid/content/Context;Landroid/app/PendingIntent;)V

    .line 744
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mDailyReportExpiry:Landroid/app/PendingIntent;

    .line 747
    :cond_0
    const/4 v0, 0x0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string v2, "DRPT"

    const-string v3, "next_drpt_schedule"

    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->remove(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 752
    .local v1, "phoneId":I
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendStoredLog(ILjava/lang/String;)I

    .line 753
    const-string v3, "DRCS"

    invoke-direct {p0, v1, v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendStoredLog(ILjava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 754
    nop

    .end local v1    # "phoneId":I
    goto :goto_0

    .line 762
    :catchall_0
    move-exception v0

    goto :goto_1

    .line 755
    :catch_0
    move-exception v0

    .line 756
    .local v0, "e":Ljava/lang/Exception;
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 757
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    if-eqz v1, :cond_1

    .line 758
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendLogToAgent: Exception - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 762
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->scheduleDailyReport()V

    .line 763
    nop

    .line 764
    return-void

    .line 762
    :goto_1
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->scheduleDailyReport()V

    throw v0
.end method

.method public static requestToSendStoredLog(ILandroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p0, "phoneId"    # I
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "feature"    # Ljava/lang/String;

    .line 1198
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://com.sec.imsservice.log/send/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p0}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1202
    goto :goto_0

    .line 1200
    :catch_0
    move-exception v0

    .line 1201
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "requestToSendStoredLog: Exception - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V

    .line 1203
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private scheduleDailyReport()V
    .locals 12

    .line 1002
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mDailyReportExpiry:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 1003
    return-void

    .line 1006
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "DRPT"

    invoke-static {v1, v0, v2, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1009
    .local v0, "spDrpt":Landroid/content/SharedPreferences;
    const-wide/16 v2, 0x0

    .line 1010
    .local v2, "delay":J
    const-string v4, "next_drpt_schedule"

    const-wide/16 v5, 0x0

    invoke-interface {v0, v4, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 1011
    .local v7, "scheduledTime":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 1013
    .local v9, "curTime":J
    cmp-long v11, v7, v5

    if-lez v11, :cond_1

    cmp-long v11, v7, v9

    if-gtz v11, :cond_1

    .line 1014
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "scheduleDailyReport: DRPT timer is expired. Sending it now."

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1016
    :cond_1
    cmp-long v5, v7, v5

    if-nez v5, :cond_2

    .line 1017
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getPeriodForDailyReport()I

    move-result v5

    int-to-long v5, v5

    add-long v7, v9, v5

    .line 1020
    :cond_2
    sub-long v2, v7, v9

    .line 1021
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5, v4, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1024
    :goto_0
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "scheduleDailyReport: delay ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "] scheduled time ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.sec.imsservice.ACTION_DAILY_REPORT_EXPIRED"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1028
    .local v4, "i":Landroid/content/Intent;
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const/high16 v6, 0x8000000

    invoke-static {v5, v1, v4, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mDailyReportExpiry:Landroid/app/PendingIntent;

    .line 1030
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mDailyReportExpiry:Landroid/app/PendingIntent;

    invoke-static {v1, v5, v2, v3}, Lcom/sec/internal/ims/util/AlarmTimer;->start(Landroid/content/Context;Landroid/app/PendingIntent;J)V

    .line 1031
    return-void
.end method

.method private sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 11
    .param p1, "type"    # I
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "feature"    # Ljava/lang/String;
    .param p4, "hitType"    # Ljava/lang/String;
    .param p5, "ver"    # Ljava/lang/String;
    .param p6, "manufacture"    # Ljava/lang/String;
    .param p7, "dev_custom_dataset"    # Ljava/lang/String;
    .param p8, "custom_dataset"    # Ljava/lang/String;
    .param p9, "pri_custom_dataset"    # Ljava/lang/String;

    .line 860
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string v1, "HqmManagerService"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/SemHqmManager;

    .line 861
    .local v0, "hqm":Landroid/os/SemHqmManager;
    if-nez v0, :cond_0

    .line 862
    const/4 v1, 0x0

    return v1

    .line 864
    :cond_0
    move-object v1, v0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Landroid/os/SemHqmManager;->sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    return v1
.end method

.method public static sendJanskyLoginReport()V
    .locals 7

    .line 1410
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-string v3, "jansky_data"

    const-string v4, "jansky_data_login"

    invoke-static {v2, v0, v3, v4, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getInt(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 1412
    .local v0, "janskyLogin":I
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current JanskyLogin status("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    if-nez v0, :cond_0

    .line 1414
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 1415
    .local v2, "logginJK":Landroid/content/ContentValues;
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "JALC"

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1416
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "overwrite_mode"

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1417
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sendJanskyLoginReport: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    sget-object v4, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string v5, "DRPT"

    invoke-static {v1, v4, v5, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 1419
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->setJanskyLoginReport(I)V

    .line 1421
    .end local v2    # "logginJK":Landroid/content/ContentValues;
    :cond_0
    return-void
.end method

.method public static sendLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 4
    .param p0, "phoneId"    # I
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "log"    # Landroid/content/ContentValues;

    .line 1162
    const-string/jumbo v0, "send_mode"

    invoke-virtual {p3, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 1163
    .local v1, "sendMode":Ljava/lang/Integer;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_1

    .line 1164
    :cond_0
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1167
    :cond_1
    const-string v0, "feature"

    invoke-virtual {p3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1170
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "content://com.sec.imsservice.log"

    invoke-static {v2, p0}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, p3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1174
    goto :goto_0

    .line 1172
    :catch_0
    move-exception v0

    .line 1173
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendLogToAgent: Exception - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V

    .line 1176
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private sendLogs(ILjava/lang/String;Landroid/content/ContentValues;)Z
    .locals 16
    .param p1, "phoneId"    # I
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "cv"    # Landroid/content/ContentValues;

    .line 812
    move-object/from16 v11, p0

    move-object/from16 v12, p2

    invoke-direct {v11, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getFeatureLock(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v13

    monitor-enter v13

    .line 813
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendLogs: feature ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 815
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Landroid/content/ContentValues;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 816
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sendLogs: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] is null or empty!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 817
    const/4 v0, 0x0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 820
    :cond_0
    const/4 v1, 0x0

    .line 822
    .local v1, "json":Lorg/json/JSONObject;
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    move-object v1, v0

    .line 825
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getCommonHeader(I)Landroid/content/ContentValues;

    move-result-object v0

    .line 826
    .local v0, "commonHeader":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 827
    .local v3, "key":Ljava/lang/String;
    invoke-virtual {v0, v3}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 828
    nop

    .end local v3    # "key":Ljava/lang/String;
    goto :goto_0

    .line 831
    :cond_1
    invoke-virtual/range {p3 .. p3}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 832
    .restart local v3    # "key":Ljava/lang/String;
    move-object/from16 v14, p3

    :try_start_2
    invoke-virtual {v14, v3}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 833
    .local v4, "obj":Ljava/lang/Object;
    if-nez v4, :cond_2

    .line 834
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "sendLogs: ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] is null!"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 835
    goto :goto_1

    .line 838
    :cond_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 839
    nop

    .end local v3    # "key":Ljava/lang/String;
    .end local v4    # "obj":Ljava/lang/Object;
    goto :goto_1

    .line 840
    .end local v0    # "commonHeader":Landroid/content/ContentValues;
    :catch_0
    move-exception v0

    goto :goto_2

    .line 831
    .restart local v0    # "commonHeader":Landroid/content/ContentValues;
    :cond_3
    move-object/from16 v14, p3

    .line 842
    .end local v0    # "commonHeader":Landroid/content/ContentValues;
    move-object v0, v1

    goto :goto_3

    .line 840
    :catch_1
    move-exception v0

    move-object/from16 v14, p3

    .line 841
    .local v0, "e":Lorg/json/JSONException;
    :goto_2
    :try_start_3
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendLogs: JSONException! "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    .line 844
    .end local v1    # "json":Lorg/json/JSONObject;
    .local v0, "json":Lorg/json/JSONObject;
    :goto_3
    invoke-direct {v11, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->normalizeLog(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    move-object v15, v1

    .line 845
    .local v15, "log":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "sendLogs: send ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    const/4 v2, 0x0

    const-string v3, "Telephony"

    const-string/jumbo v5, "sm"

    const-string v6, "0.0"

    const-string/jumbo v7, "sec"

    const-string v8, ""

    const-string v10, ""

    move-object/from16 v1, p0

    move-object/from16 v4, p2

    move-object v9, v15

    invoke-direct/range {v1 .. v10}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendHWParamToHQM(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 848
    const-string v1, "DRPT"

    invoke-virtual {v12, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 849
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->URI_DRPT:Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 851
    .end local v0    # "json":Lorg/json/JSONObject;
    .end local v15    # "log":Ljava/lang/String;
    :cond_4
    monitor-exit v13

    .line 853
    const/4 v0, 0x1

    return v0

    .line 851
    :catchall_0
    move-exception v0

    move-object/from16 v14, p3

    :goto_4
    monitor-exit v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_4
.end method

.method private sendStoredLog(ILjava/lang/String;)I
    .locals 12
    .param p1, "phoneId"    # I
    .param p2, "uriLastSeg"    # Ljava/lang/String;

    .line 869
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getFeatureName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 870
    .local v0, "feature":Ljava/lang/String;
    const-string v1, "UNKNOWN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 871
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendStoredLog: Invalid feature ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 872
    return v2

    .line 875
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sendStoredLog: feature ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 877
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getFeatureLock(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 878
    :try_start_0
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {p1, v3, v0, v2, v2}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 880
    .local v3, "logStorage":Landroid/content/SharedPreferences;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 882
    .local v4, "cv":Landroid/content/ContentValues;
    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 883
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 884
    .local v7, "key":Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    .line 885
    .local v8, "obj":Ljava/lang/Object;
    instance-of v9, v8, Ljava/lang/Integer;

    if-eqz v9, :cond_1

    .line 886
    move-object v9, v8

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_1

    .line 887
    :cond_1
    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_2

    .line 888
    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v4, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 889
    :cond_2
    instance-of v9, v8, Ljava/lang/Long;

    if-eqz v9, :cond_3

    .line 890
    move-object v9, v8

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_1

    .line 892
    :cond_3
    sget-object v9, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "sendStoredLog: ["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "] has wrong data type!"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, p1, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 895
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;*>;"
    .end local v7    # "key":Ljava/lang/String;
    .end local v8    # "obj":Ljava/lang/Object;
    :goto_1
    goto :goto_0

    .line 897
    :cond_4
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Landroid/content/ContentValues;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 898
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "sendStoredLog: ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] is null or empty"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, p1, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(ILjava/lang/String;)V

    .line 899
    monitor-exit v1

    return v2

    .line 903
    :cond_5
    const-string v5, "DRPT"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, -0x1

    const/4 v7, 0x1

    if-eqz v5, :cond_9

    .line 904
    const-string v5, "VLTS"

    .line 905
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v8, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVoiceCallType(Landroid/content/Context;II)I

    move-result v8

    if-nez v8, :cond_6

    .line 906
    move v8, v7

    goto :goto_2

    :cond_6
    move v8, v2

    .line 905
    :goto_2
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 904
    invoke-virtual {v4, v5, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 907
    const-string v5, "VILS"

    .line 908
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v8, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getVideoCallType(Landroid/content/Context;II)I

    move-result v6

    if-nez v6, :cond_7

    .line 909
    move v6, v7

    goto :goto_3

    :cond_7
    move v6, v2

    .line 908
    :goto_3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 907
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 910
    const-string v5, "VWES"

    .line 911
    sget-object v6, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v6, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->isEnabled(Landroid/content/Context;I)Z

    move-result v6

    if-eqz v6, :cond_8

    move v2, v7

    :cond_8
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 910
    invoke-virtual {v4, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 912
    const-string v2, "VWPS"

    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v5, v7, p1}, Lcom/sec/internal/ims/config/VowifiConfig;->getPrefMode(Landroid/content/Context;II)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 916
    const-string v2, "next_drpt_schedule"

    invoke-virtual {v4, v2}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    goto :goto_5

    .line 917
    :cond_9
    const-string v5, "DRCS"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 918
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v5}, Lcom/sec/internal/ims/config/ImsUtil;->isSmsAppDefault(Landroid/content/Context;)Z

    move-result v5

    .line 919
    .local v5, "isSecMessageInUse":Z
    const-string v8, "CMAS"

    if-eqz v5, :cond_a

    goto :goto_4

    :cond_a
    move v2, v7

    :goto_4
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v8, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 920
    if-nez v5, :cond_b

    .line 921
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/provider/Telephony$Sms;->getDefaultSmsPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 922
    .local v2, "smsPkg":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_b

    .line 923
    const-string v8, "CMDA"

    invoke-virtual {v4, v8, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    .end local v2    # "smsPkg":Ljava/lang/String;
    :cond_b
    const-string v2, "RUSS"

    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    invoke-static {v8, v6, p1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v2, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 930
    .end local v5    # "isSecMessageInUse":Z
    :cond_c
    :goto_5
    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "sendStoredLog: send logs of ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, p1, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 931
    invoke-direct {p0, p1, v0, v4}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendLogs(ILjava/lang/String;Landroid/content/ContentValues;)Z

    .line 933
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 934
    .end local v3    # "logStorage":Landroid/content/SharedPreferences;
    .end local v4    # "cv":Landroid/content/ContentValues;
    monitor-exit v1

    .line 936
    return v7

    .line 934
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public static setCommonHeader(ILandroid/content/ContentValues;)V
    .locals 14
    .param p0, "phoneId"    # I
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 1054
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 1055
    return-void

    .line 1058
    :cond_0
    if-gez p0, :cond_1

    .line 1059
    const/4 p0, 0x0

    .line 1062
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    monitor-enter v0

    .line 1063
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "previous_common_header"

    const/4 v3, 0x0

    invoke-static {p0, v1, v2, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1066
    .local v1, "prevCommonHeader":Landroid/content/SharedPreferences;
    const-string v2, "PLMN"

    const-string v4, ""

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1067
    .local v2, "oldMccMnc":Ljava/lang/String;
    const-string v4, "MNON"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1068
    .local v4, "oldMnoName":Ljava/lang/String;
    const-string v5, "SREV"

    const/4 v6, 0x1

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1070
    .local v5, "oldSREV":Ljava/lang/Integer;
    const-string v6, "PLMN"

    invoke-virtual {p1, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1071
    .local v6, "newMccMnc":Ljava/lang/String;
    const-string v7, "MNON"

    invoke-virtual {p1, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1073
    .local v7, "newMnoName":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "setCommonHeader: oldMccMnc ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "], oldMnoName ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "], oldSREV ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "] ==> newMccMnc ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "], newMnoName ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "], newSREV ["

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xf

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "]"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, p0, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 1078
    invoke-static {v2, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 1079
    invoke-static {v4, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-eq v10, v8, :cond_4

    .line 1080
    :cond_2
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/ContentValues;

    invoke-virtual {v8}, Landroid/content/ContentValues;->size()I

    move-result v8

    if-nez v8, :cond_3

    .line 1082
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string v9, "DRPT"

    invoke-static {p0, v8, v9, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 1084
    .local v8, "logStorage":Landroid/content/SharedPreferences;
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1086
    sget-object v9, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const-string v11, "DRCS"

    invoke-static {p0, v9, v11, v3, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 1088
    .end local v8    # "logStorage":Landroid/content/SharedPreferences;
    .local v3, "logStorage":Landroid/content/SharedPreferences;
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1090
    sget-object v8, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v9, "Discard stored DRPT/DRCS due to change of common header"

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1091
    .end local v3    # "logStorage":Landroid/content/SharedPreferences;
    goto :goto_0

    .line 1092
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v8, "SIM howswap; DRPT/DRCS might be sent already when ABSENT"

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1097
    :cond_4
    :goto_0
    const-string v3, "SREV"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p1, v3, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1098
    const-string v3, "SLOT"

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {p1, v3, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1099
    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sCommonHeader:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ContentValues;

    invoke-virtual {v3, p1}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1102
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 1103
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {p1}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 1104
    .local v9, "key":Ljava/lang/String;
    invoke-virtual {p1, v9}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 1105
    .local v10, "obj":Ljava/lang/Object;
    if-nez v10, :cond_5

    .line 1106
    sget-object v11, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "setCommonHeader: ["

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "] is null!"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V

    .line 1107
    goto :goto_1

    .line 1110
    :cond_5
    instance-of v11, v10, Ljava/lang/Integer;

    if-eqz v11, :cond_6

    .line 1111
    move-object v11, v10

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-interface {v3, v9, v11}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 1112
    :cond_6
    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_7

    .line 1113
    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    invoke-interface {v3, v9, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 1114
    :cond_7
    instance-of v11, v10, Ljava/lang/Long;

    if-eqz v11, :cond_8

    .line 1115
    move-object v11, v10

    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    invoke-interface {v3, v9, v11, v12}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_2

    .line 1117
    :cond_8
    sget-object v11, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "setCommonHeader: ["

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "] has wrong data type!"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V

    .line 1119
    .end local v9    # "key":Ljava/lang/String;
    .end local v10    # "obj":Ljava/lang/Object;
    :goto_2
    goto :goto_1

    .line 1121
    :cond_9
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1122
    .end local v1    # "prevCommonHeader":Landroid/content/SharedPreferences;
    .end local v2    # "oldMccMnc":Ljava/lang/String;
    .end local v3    # "editor":Landroid/content/SharedPreferences$Editor;
    .end local v4    # "oldMnoName":Ljava/lang/String;
    .end local v5    # "oldSREV":Ljava/lang/Integer;
    .end local v6    # "newMccMnc":Ljava/lang/String;
    .end local v7    # "newMnoName":Ljava/lang/String;
    monitor-exit v0

    .line 1123
    return-void

    .line 1122
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static setJanskyLoginReport(I)V
    .locals 4
    .param p0, "jkrpt"    # I

    .line 1403
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setJanskyLogin status to("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1404
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    const/4 v1, -0x1

    const-string v2, "jansky_data"

    const-string v3, "jansky_data_login"

    invoke-static {v1, v0, v2, v3, p0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1406
    return-void
.end method

.method public static storeLogToAgent(ILandroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;)V
    .locals 4
    .param p0, "phoneId"    # I
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "log"    # Landroid/content/ContentValues;

    .line 1181
    const-string/jumbo v0, "send_mode"

    invoke-virtual {p3, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 1182
    .local v1, "sendMode":Ljava/lang/Integer;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_1

    .line 1183
    :cond_0
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1186
    :cond_1
    const-string v0, "feature"

    invoke-virtual {p3, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1189
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "content://com.sec.imsservice.log"

    invoke-static {v2, p0}, Lcom/sec/internal/ims/config/ImsUtil;->buildUri(Ljava/lang/String;I)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2, p3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1193
    goto :goto_0

    .line 1191
    :catch_0
    move-exception v0

    .line 1192
    .local v0, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "storeLogToAgent: Exception - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->logAndAdd(Landroid/content/Context;Ljava/lang/String;)V

    .line 1194
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-void
.end method

.method private storeLogs(ILjava/lang/String;Landroid/content/ContentValues;I)Z
    .locals 17
    .param p1, "phoneId"    # I
    .param p2, "feature"    # Ljava/lang/String;
    .param p3, "cv"    # Landroid/content/ContentValues;
    .param p4, "overWrite"    # I

    .line 940
    move-object/from16 v1, p2

    move/from16 v2, p4

    move-object/from16 v3, p0

    invoke-direct {v3, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getFeatureLock(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 941
    :try_start_0
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/config/ImsUtil;->isNullOrEmpty(Landroid/content/ContentValues;)Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    .line 942
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "storeLogs: ["

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "] is null or empty"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 943
    monitor-exit v4

    return v5

    .line 946
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    move/from16 v6, p1

    invoke-static {v6, v0, v1, v5, v5}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v0

    move-object v7, v0

    .line 948
    .local v7, "logStorage":Landroid/content/SharedPreferences;
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object v8, v0

    .line 950
    .local v8, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-virtual/range {p3 .. p3}, Landroid/content/ContentValues;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v10, 0x1

    if-eqz v0, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v11, v0

    .line 951
    .local v11, "key":Ljava/lang/String;
    move-object/from16 v12, p3

    :try_start_1
    invoke-virtual {v12, v11}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    .line 952
    .local v13, "obj":Ljava/lang/Object;
    if-nez v13, :cond_1

    .line 953
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "storeLogs: ["

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "] is null!"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 954
    goto :goto_0

    .line 958
    :cond_1
    :try_start_2
    instance-of v0, v13, Ljava/lang/Integer;

    const/4 v14, 0x2

    if-eqz v0, :cond_4

    .line 959
    move-object v0, v13

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 960
    .local v0, "numToSet":I
    invoke-interface {v7, v11, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v15

    .line 962
    .local v15, "storedVal":I
    if-ne v2, v10, :cond_2

    .line 963
    add-int/2addr v0, v15

    goto :goto_1

    .line 964
    :cond_2
    if-ne v2, v14, :cond_3

    if-gt v0, v15, :cond_3

    .line 966
    move v0, v15

    .line 969
    :cond_3
    :goto_1
    invoke-interface {v8, v11, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 970
    nop

    .end local v0    # "numToSet":I
    .end local v15    # "storedVal":I
    goto :goto_3

    :cond_4
    instance-of v0, v13, Ljava/lang/Long;

    if-eqz v0, :cond_7

    .line 971
    move-object v0, v13

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    .line 972
    .local v15, "numToSet":J
    const-wide/16 v5, 0x0

    invoke-interface {v7, v11, v5, v6}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    .line 974
    .local v5, "storedVal":J
    if-ne v2, v10, :cond_5

    .line 975
    add-long/2addr v15, v5

    move-wide v14, v15

    goto :goto_2

    .line 976
    :cond_5
    if-ne v2, v14, :cond_6

    cmp-long v0, v15, v5

    if-gtz v0, :cond_6

    .line 978
    move-wide v15, v5

    move-wide v14, v15

    goto :goto_2

    .line 981
    :cond_6
    move-wide v14, v15

    .end local v15    # "numToSet":J
    .local v14, "numToSet":J
    :goto_2
    invoke-interface {v8, v11, v14, v15}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 982
    nop

    .end local v5    # "storedVal":J
    .end local v14    # "numToSet":J
    goto :goto_3

    :cond_7
    instance-of v0, v13, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 983
    move-object v0, v13

    check-cast v0, Ljava/lang/String;

    invoke-interface {v8, v11, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 985
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "storeLogs: ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "] has wrong data type!"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/ClassCastException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 990
    :goto_3
    nop

    .line 992
    .end local v11    # "key":Ljava/lang/String;
    .end local v13    # "obj":Ljava/lang/Object;
    move/from16 v6, p1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 987
    .restart local v11    # "key":Ljava/lang/String;
    .restart local v13    # "obj":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 988
    .local v0, "e":Ljava/lang/ClassCastException;
    :try_start_3
    sget-object v5, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "storeLogs: ClassCastException! key: ["

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "]!"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 989
    move/from16 v6, p1

    const/4 v5, 0x0

    goto/16 :goto_0

    .line 994
    .end local v0    # "e":Ljava/lang/ClassCastException;
    .end local v11    # "key":Ljava/lang/String;
    .end local v13    # "obj":Ljava/lang/Object;
    :cond_9
    move-object/from16 v12, p3

    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "storeLogs: feature ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 996
    .end local v7    # "logStorage":Landroid/content/SharedPreferences;
    .end local v8    # "editor":Landroid/content/SharedPreferences$Editor;
    monitor-exit v4

    .line 998
    return v10

    .line 996
    :catchall_0
    move-exception v0

    move-object/from16 v12, p3

    :goto_4
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_1
    move-exception v0

    goto :goto_4
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selecArgs"    # [Ljava/lang/String;

    .line 724
    const/4 v0, 0x0

    return v0
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 2
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "writer"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 735
    new-instance v0, Lcom/sec/internal/ims/util/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 736
    .local v0, "pw":Lcom/sec/internal/ims/util/IndentingPrintWriter;
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V

    .line 737
    return-void
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 730
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "cv"    # Landroid/content/ContentValues;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 695
    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_2

    .line 700
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 701
    .local v0, "phoneId":I
    const-string v1, "feature"

    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 702
    .local v2, "feature":Ljava/lang/String;
    const-string/jumbo v3, "send_mode"

    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    .line 703
    .local v4, "sendMode":Ljava/lang/Integer;
    const-string/jumbo v5, "overwrite_mode"

    invoke-virtual {p2, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 704
    .local v6, "overWriteMode":Ljava/lang/Integer;
    if-nez v6, :cond_1

    .line 705
    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 709
    :cond_1
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 710
    invoke-virtual {p2, v3}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 711
    invoke-virtual {p2, v5}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 713
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 715
    :cond_2
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_4

    .line 716
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v0, v2, p2, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->storeLogs(ILjava/lang/String;Landroid/content/ContentValues;I)Z

    goto :goto_1

    .line 714
    :cond_3
    :goto_0
    invoke-direct {p0, v0, v2, p2}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendLogs(ILjava/lang/String;Landroid/content/ContentValues;)Z

    .line 719
    :cond_4
    :goto_1
    return-object p1

    .line 696
    .end local v0    # "phoneId":I
    .end local v2    # "feature":Ljava/lang/String;
    .end local v4    # "sendMode":Ljava/lang/Integer;
    .end local v6    # "overWriteMode":Ljava/lang/Integer;
    :cond_5
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const-string v1, "insert: parameter Uri or ContentValues has unexpected null value"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()Z
    .locals 5

    .line 610
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->getContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    .line 612
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsLogAgent;

    monitor-enter v0

    .line 614
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    if-nez v1, :cond_0

    .line 615
    new-instance v1, Lcom/sec/internal/ims/util/SimpleEventLog;

    sget-object v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->LOG_TAG:Ljava/lang/String;

    const/16 v4, 0xc8

    invoke-direct {v1, v2, v3, v4}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    sput-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 617
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 619
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->scheduleDailyReport()V

    .line 621
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 622
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.intent.action.BIG_DATA_INFO"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 623
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 624
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 625
    const-string v1, "com.sec.imsservice.ACTION_DAILY_REPORT_EXPIRED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 627
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent$1;-><init>(Lcom/sec/internal/ims/imsservice/ImsLogAgent;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 655
    const/4 v1, 0x1

    return v1

    .line 617
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selecArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 663
    const/4 v0, 0x0

    return-object v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 4
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "cv"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selecArgs"    # [Ljava/lang/String;

    .line 668
    const/4 v0, 0x0

    .line 669
    .local v0, "rtn":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 685
    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update: Invalid uri ["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    goto :goto_1

    .line 671
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v1

    .line 672
    .local v1, "feature":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v2

    .line 674
    .local v2, "phoneId":I
    const-string v3, "DRPT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 675
    const-string v3, "DRCS"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 679
    :cond_1
    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->sendStoredLog(ILjava/lang/String;)I

    move-result v0

    .line 682
    goto :goto_1

    .line 676
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/ImsLogAgent;->onDailyReport()V

    .line 677
    const/4 v0, 0x1

    .line 689
    .end local v1    # "feature":Ljava/lang/String;
    .end local v2    # "phoneId":I
    :goto_1
    return v0
.end method
