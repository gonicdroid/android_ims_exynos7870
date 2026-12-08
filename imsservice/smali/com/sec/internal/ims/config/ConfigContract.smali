.class public Lcom/sec/internal/ims/config/ConfigContract;
.super Ljava/lang/Object;
.source "ConfigContract.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/ConfigContract$ConfigTable;,
        Lcom/sec/internal/ims/config/ConfigContract$ConfigPath;,
        Lcom/sec/internal/ims/config/ConfigContract$VALUE;,
        Lcom/sec/internal/ims/config/ConfigContract$PATH;,
        Lcom/sec/internal/ims/config/ConfigContract$PVALUE;,
        Lcom/sec/internal/ims/config/ConfigContract$PNAME;,
        Lcom/sec/internal/ims/config/ConfigContract$ATCMD;,
        Lcom/sec/internal/ims/config/ConfigContract$TEMPLATE;,
        Lcom/sec/internal/ims/config/ConfigContract$KEY;,
        Lcom/sec/internal/ims/config/ConfigContract$URL;,
        Lcom/sec/internal/ims/config/ConfigContract$BUILD;
    }
.end annotation


# static fields
.field public static final APPID_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final AUTHORITY:Ljava/lang/String; = "com.samsung.rcs.autoconfigurationprovider"

.field public static final AUTO_CONFIGURATION_URI:Landroid/net/Uri;

.field public static final PATH_TABLE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final STORAGE_DEFAULT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 27
    const-string v0, "content://com.samsung.rcs.autoconfigurationprovider/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract;->AUTO_CONFIGURATION_URI:Landroid/net/Uri;

    .line 257
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    .line 260
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v1, "0"

    const-string/jumbo v2, "root/vers/version"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v2, "backup/vers/version"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 262
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v2, "root/vers/validity"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v2, "info/completed"

    const-string v3, "false"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v2, ""

    const-string v3, "info/tc_popup_user_accept"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v3, "info/next_autoconfig_time"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string v3, "info/start_msisdn_timer"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/token/token"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/services/rcsdisabledstate"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/policy/sms_port"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/eap_aka"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/eap_aka/eap_aka_challenge"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/serviceproviderext/spgurl"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->STORAGE_DEFAULT:Ljava/util/Map;

    const-string/jumbo v1, "root/serviceproviderext/params-url"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 607
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    .line 611
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/vers/"

    const-string/jumbo v2, "version"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 612
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/vers/"

    const-string/jumbo v2, "validity"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 613
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/token/"

    const-string/jumbo v2, "token"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 616
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v1, "info/msisdn/"

    const-string/jumbo v2, "skip_count"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 617
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v1, "info/msisdn/"

    const-string v2, "msgui_display"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 620
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/"

    const-string v2, "home_network_domain_name"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 622
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/"

    const-string/jumbo v2, "private_user_identity"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 624
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/"

    const-string v2, "keep_alive_enabled"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 628
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/ext/"

    const-string v2, "maxsizeimageshare"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 630
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "maxtimevideoshare"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 632
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "q-value"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 634
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "inturlfmt"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 636
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "naturlfmt"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 638
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "rcsVolteSingleRegistration"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 640
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "endUserConfReqId"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 642
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "uuid_Value"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 646
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/appauth/"

    const-string v2, "UserName"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 648
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/appauth/"

    const-string v2, "UserPwd"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 650
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/0/appauth/"

    const-string/jumbo v2, "realm"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 654
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/services/"

    const-string v2, "SupportedRCSVersions"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 656
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "SupportedRCSProfileVersions"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 658
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "rcsDisabledState"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 660
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "presencePrfl"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 662
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ChatAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 664
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "GroupChatAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 666
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 668
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "standaloneMsgAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 670
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "geolocPullAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 672
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "geolocPushAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 674
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "vsAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 676
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "isAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 678
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "rcsIPVoiceCallAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 680
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "rcsIPVideoCallAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 682
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "IR94VideoAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 684
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "allowRCSExtensions"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 686
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "composerAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 688
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "sharedMapAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 690
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "sharedSketchAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 692
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "postCallAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 696
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/services/ext/dataoff/"

    const-string/jumbo v2, "rcsMessagingDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 698
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "fileTransferDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 700
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "smsoIPDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 702
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "mmsDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 704
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "contentShareDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 706
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "preAndPostCallDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 708
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "volteDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 710
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "IPVideoCallDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 712
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "provisioningDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 714
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "syncDataOff"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 718
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/capdiscovery/"

    const-string v2, "disableInitialAddressBookScan"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 720
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pollingperiod"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 722
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pollingrate"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 724
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pollingrateperiod"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 726
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "capinfoexpiry"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 728
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "nonRCScapInfoExpiry"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 730
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "defaultdisc"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 732
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "capDiscCommonStack"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 734
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "maxentriesinlist"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 736
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/capdiscovery/ext/joyn/"

    const-string v2, "msgcapvalidity"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 738
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/capdiscovery/ext/joyn/"

    const-string v2, "lastseenactive"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 742
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/presence/"

    const-string v2, "PublishTimer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 744
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "source-throttlepublish"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 746
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "max-number-ofsubscriptions-inpresence-list"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 748
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "RLS-URI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 750
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/presence/location/"

    const-string v2, "locinfomaxvalidtime"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 752
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/presence/location/"

    const-string v2, "client-obj-datalimit"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 756
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/im/"

    const-string v2, "imMsgTech"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 758
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "imcapalwayson"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 760
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "imWarnSF"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 762
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "GroupChatFullStandFwd"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 764
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "GroupChatOnlyFStandFwd"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 766
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "smsfallbackauth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 768
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "imCapNonRCS"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 770
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "imwarniw"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 772
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "autaccept"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 774
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "imsessionstart"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 776
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "autacceptgroupchat"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 778
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "firstMessageInvite"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 780
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "TimerIdle"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 782
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "maxConcurrentSession"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 784
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "multiMediaChat"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 786
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MaxSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 788
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "maxsize1to1"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 790
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "maxsize1tom"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 792
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftWarnSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 794
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MaxSizeFileTr"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 796
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MaxSizeFileTrIncoming"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 798
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftThumb"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 800
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftStAndFwEnabled"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 802
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftCapalwaysON"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 804
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftautaccept"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 806
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPCSURI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 808
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPDLURI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 810
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPCSUser"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 812
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPCSPwd"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 814
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftDefaultMech"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 816
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPFallback"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 818
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pres-srv-cap"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 820
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "deferred-msg-func-uri"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 822
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "max_adhoc_group_size"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 824
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "conf-fcty-uri"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 826
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "exploder-uri"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 828
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "mass-fcty-uri"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 830
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ChatRevokeTimer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 832
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPftWarnSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 834
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPMaxSizeFileTr"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 836
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPMaxSizeFileTrIncoming"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 838
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "max_adhoc_open_group_size"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 840
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/im/ext/"

    const-string v2, "cbftHTTPCSURI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 842
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MaxSizeExtraFileTr"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 844
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPExtraCSURI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 846
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MaxIMDNAggregation"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 850
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/cpm/standalonemsg/"

    const-string v2, "MaxSizeStandalone"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 852
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/messaging/standalonemsg/"

    const-string v2, "MaxSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 854
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/messaging/standalonemsg/"

    const-string v2, "SwitchoverSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 858
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/cpm/messagestore/"

    const-string v2, "Url"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 860
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "Url"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 862
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "root/application/1/cpm/"

    const-string v3, "messagestore/UserName"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 864
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "root/application/1/cpm/"

    const-string v3, "messagestore/UserPwd"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 866
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "EventRpting"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 868
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "AuthArchive"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 870
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "SyncTimer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 872
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "DataConnectionSyncTimer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 874
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "SMSStore"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 876
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MMSStore"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 880
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/other/"

    const-string/jumbo v2, "warnsizeimageshare"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 882
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/other/"

    const-string v2, "extensionsMaxMSRPSize"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 884
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/other/"

    const-string v2, "callComposerTimerIdle"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 889
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/xdms/"

    const-string/jumbo v2, "xcaprooturi"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 893
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/other/transportproto/"

    const-string/jumbo v2, "psmedia"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 895
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "wifimedia"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 897
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pssignalling"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 899
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "wifisignalling"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 901
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "psrtmedia"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 903
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "pssignallingroaming"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 905
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "psmediaroaming"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 907
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "psrtmediaroaming"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 909
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "wifirtmedia"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 913
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/ux/"

    const-string v2, "messagingUX"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 915
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "userAliasAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 917
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "spamNotificationText"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 919
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "tokenLinkNotificationText"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 921
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "unavailableEndpointText"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 923
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "videoAndEnCallUX"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 925
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "IR51SwitchUx"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 927
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "msgFBDefault"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 929
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftFBDefault"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 931
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "callLogsBearerDiffer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 933
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "allowEnrichedChatbotSearchDefault"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 937
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/clientcontrol/"

    const-string/jumbo v2, "reconnectGuardTimer"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 939
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "cfsTrigger"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 941
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "max1toManyRecipients"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 943
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "1toManySelectedTech"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 945
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "displayNotificationSwitch"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 947
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftMax1ToManyRecipients"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 949
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v2, "serviceAvailabilityInfoExpiry"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 951
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ftHTTPCapAlwaysOn"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 955
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/messaging/chatbot/"

    const-string v2, "ChatbotDirectory"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 957
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "BotinfoFQDNRoot"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 959
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ChatbotBlacklist"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 961
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MsgHistorySelectable"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 963
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "SpecificChatbotsList"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 965
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "IdentityInEnrichedSearch"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 967
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "PrivacyDisable"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 969
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "ChatbotMsgTech"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 973
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/messaging/messagestore/"

    const-string v2, "MsgStoreUrl"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 975
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MsgStoreNotifUrl"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 977
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MsgStoreAuth"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 979
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MsgStoreUserName"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 981
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string v2, "MsgStoreUserPwd"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 985
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/application/1/messaging/plugins/"

    const-string v2, "catalogURI"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 989
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/services/"

    const-string/jumbo v2, "rcsDisabledState"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 991
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/serviceproviderext/"

    const-string/jumbo v2, "spgUrl"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 992
    sget-object v0, Lcom/sec/internal/ims/config/ConfigContract;->PATH_TABLE:Ljava/util/Map;

    const-string/jumbo v1, "root/serviceproviderext/"

    const-string/jumbo v2, "params-url"

    invoke-static {v1, v2}, Lcom/sec/internal/ims/config/ConfigContract;->getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1004
    new-instance v0, Lcom/sec/internal/ims/config/ConfigContract$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/ConfigContract$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract;->APPID_MAP:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getPathTable(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 4
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "param"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1015
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1016
    .local v0, "ret":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1017
    .local v1, "fullpath":Ljava/lang/String;
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1018
    return-object v0
.end method
