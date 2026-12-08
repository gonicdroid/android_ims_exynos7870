.class public Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;
.super Ljava/lang/Object;
.source "CscParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/util/CscParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CustomerSettingTable"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable$DeviceManagement;,
        Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable$RCS;,
        Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable$VoLTE;
    }
.end annotation


# static fields
.field private static final mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final mGlobalSettingsTable:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1065
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    .line 1070
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "EnableVoLTEindicator"

    const-string/jumbo v2, "show_volte_regi_icon"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1073
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "SS_PS_Control_Preference"

    const-string/jumbo v2, "ss_control_pref"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1076
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "SS_CSFBwithIMSerror"

    const-string/jumbo v2, "ss_csfb_with_imserror"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1079
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "Voice_Domain_Preference_EUTRAN"

    const-string/jumbo v2, "voice_domain_pref_eutran"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1082
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "emergency_domain_setting"

    const-string v2, "Emregencycall_Domain"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1085
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v2, "Emergencycall_Domain"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "USSD_Domain_Preference"

    const-string/jumbo v2, "ussd_domain_setting"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1091
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "SS_Domain_Preference"

    const-string/jumbo v2, "ss_domain_setting"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "SRVCCversion"

    const-string/jumbo v2, "srvcc_version"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "EnableIMS"

    const-string v2, "ims_enabled"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1100
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    const-string v1, "EnableVoiceoverWIFI"

    const-string/jumbo v2, "support_vowifi"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    .line 1112
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableVoLTE"

    const-string v2, "mmtel"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1113
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableVideocall"

    const-string v2, "mmtel-video"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1115
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableSMSoverIP"

    const-string/jumbo v2, "smsip"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1116
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableSS"

    const-string/jumbo v2, "ss"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1117
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableCdpn"

    const-string v2, "cdpn"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1118
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    const-string v1, "EnableRCSchatbot"

    const-string v2, "chatbot-communication"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1119
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 978
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCscImsSettingServiceSwitchTable()Ljava/util/HashMap;
    .locals 1

    .line 1122
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mCscImsSettingServiceSwitchTable:Ljava/util/HashMap;

    return-object v0
.end method

.method public static getGlobalSettingsMappingTable()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1105
    sget-object v0, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->mGlobalSettingsTable:Ljava/util/HashMap;

    return-object v0
.end method
