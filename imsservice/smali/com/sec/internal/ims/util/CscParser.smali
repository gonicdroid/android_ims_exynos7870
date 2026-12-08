.class public Lcom/sec/internal/ims/util/CscParser;
.super Ljava/lang/Object;
.source "CscParser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;
    }
.end annotation


# static fields
.field private static final CSC_EDITION_PATH:Ljava/lang/String; = "CustomerData.GeneralInfo.CSCEdition"

.field private static final CSC_PREFERENCE_NAME:Ljava/lang/String; = "CSC_INFO_PREF"

.field private static final CSC_SW_CONFIG_FILE_PATH:Ljava/lang/String; = "/system/SW_Configuration.xml"

.field private static final CUSTOMER_CSC_FILE_NAME:Ljava/lang/String; = "/customer.xml"

.field private static final CUSTOMER_CSC_FILE_PATH:Ljava/lang/String; = "/system/csc"

.field public static final IMSSETTING_STR_VERSION_PILOT:Ljava/lang/String; = "PILOT"

.field private static final IMSSETTING_VERSION_PATH:Ljava/lang/String; = "CustomerData.Settings.IMSSetting.Setting.Version"

.field public static final IMSSETTING_VERSION_PILOT:Ljava/lang/String; = "1.0"

.field private static final IMS_PATH:Ljava/lang/String; = "CustomerData.Settings.IMSSetting.NbSetting"

.field private static final KEY_CSC_EDITION:Ljava/lang/String; = "csc.key.edition"

.field private static final KEY_CSC_SALES_CODE:Ljava/lang/String; = "csc.key.salescode"

.field private static final KEY_CSC_VERSION:Ljava/lang/String; = "csc.key.version"

.field private static final KEY_OMC_VERSION:Ljava/lang/String; = "omc.key.version"

.field private static final LOG_TAG:Ljava/lang/String; = "CscParser"

.field private static final NETWORK_INFO_PATH:Ljava/lang/String; = "CustomerData.GeneralInfo.NetworkInfo"

.field private static final OMC_INFO_FILE_NAME:Ljava/lang/String; = "/omc.info"

.field private static final OMC_INFO_VERSION:Ljava/lang/String; = "version"

.field private static final PERSIST_OMCNW_PATH:Ljava/lang/String; = "persist.sys.omcnw_path"

.field private static final PERSIST_OMCNW_PATH2:Ljava/lang/String; = "persist.sys.omcnw_path2"

.field private static final PERSIST_OMC_PATH:Ljava/lang/String; = "persist.sys.omc_path"

.field private static final PERSIST_OMC_ROOT:Ljava/lang/String; = "persist.sys.omc_root"

.field private static final SALES_CODE_PATH:Ljava/lang/String; = "CustomerData.GeneralInfo.SalesCode"

.field private static final SW_CONFIG_CSCNAME:Ljava/lang/String; = "CSCName"

.field private static final SW_CONFIG_CSCVERSION:Ljava/lang/String; = "CSCVersion"

.field private static final SW_CONFIG_FILE:Ljava/lang/String; = "/SW_Configuration.xml"

.field private static sIsCscChanged:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 74
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static closeFileInputStream(Ljava/io/FileInputStream;)V
    .locals 1
    .param p0, "stream"    # Ljava/io/FileInputStream;

    .line 132
    if-eqz p0, :cond_0

    .line 134
    :try_start_0
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    goto :goto_0

    .line 135
    :catch_0
    move-exception v0

    .line 136
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 139
    .end local v0    # "e":Ljava/io/IOException;
    :cond_0
    :goto_0
    return-void
.end method

.method public static convertCscValues(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .line 903
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string/jumbo v0, "support_vowifi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_1
    const-string/jumbo v0, "voice_domain_pref_eutran"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :sswitch_2
    const-string/jumbo v0, "ss_csfb_with_imserror"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "ss_control_pref"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_4
    const-string/jumbo v0, "show_volte_regi_icon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v5

    goto :goto_1

    :sswitch_5
    const-string v0, "ims_enabled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    const-string v6, "0"

    const-string v7, "1"

    if-eqz v0, :cond_9

    if-eq v0, v5, :cond_9

    if-eq v0, v4, :cond_9

    if-eq v0, v3, :cond_9

    if-eq v0, v2, :cond_6

    if-eq v0, v1, :cond_1

    .line 939
    return-object p1

    .line 923
    :cond_1
    const-string v0, "CSVoiceOnly"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 924
    return-object v7

    .line 925
    :cond_2
    const-string v0, "CSVoicePreferred"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 926
    const-string v0, "2"

    return-object v0

    .line 927
    :cond_3
    const-string v0, "IMSPSVoicePreferred"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 928
    const-string v0, "3"

    return-object v0

    .line 929
    :cond_4
    const-string v0, "IMSPSVoiceOnly"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 930
    const-string v0, "4"

    return-object v0

    .line 932
    :cond_5
    const-string v0, ""

    return-object v0

    .line 916
    :cond_6
    const-string v0, "XCAP"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "UT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2

    .line 919
    :cond_7
    return-object v7

    .line 917
    :cond_8
    :goto_2
    return-object v6

    .line 909
    :cond_9
    const-string v0, "TRUE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 910
    return-object v7

    .line 912
    :cond_a
    return-object v6

    :sswitch_data_0
    .sparse-switch
        -0x2390752f -> :sswitch_5
        -0x16a30d1a -> :sswitch_4
        -0x9ec80bc -> :sswitch_3
        0xdcdb15e -> :sswitch_2
        0xe4bb6a9 -> :sswitch_1
        0x6fc39fbe -> :sswitch_0
    .end sparse-switch
.end method

.method private static getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;
    .locals 4
    .param p0, "stream"    # Ljava/io/FileInputStream;

    .line 109
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 110
    const-string v1, "CscParser"

    const-string v2, "no csc file"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    return-object v0

    .line 114
    :cond_0
    const/4 v1, 0x0

    .line 115
    .local v1, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v2, 0x0

    .line 118
    .local v2, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v3

    move-object v2, v3

    .line 119
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    .line 120
    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    move-object v1, v3

    .line 121
    invoke-interface {v1, p0, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    goto :goto_0

    .line 122
    :catch_0
    move-exception v0

    .line 123
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    const/4 v1, 0x0

    .line 124
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V

    .line 125
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 128
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_0
    return-object v1
.end method

.method public static getCscEdition(I)Ljava/lang/String;
    .locals 5
    .param p0, "simslot"    # I

    .line 142
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v0

    .line 143
    .local v0, "stream":Ljava/io/FileInputStream;
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    .line 145
    .local v1, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const-string v2, "CscParser"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 146
    const-string v4, "XmlPullParser is null"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 148
    return-object v3

    .line 151
    :cond_0
    const-string v4, "CustomerData.GeneralInfo.CSCEdition"

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 152
    const-string v4, "can not find CustomerData.GeneralInfo.CSCEdition"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 154
    return-object v3

    .line 158
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v4, 0x4

    if-eq v2, v4, :cond_2

    goto :goto_0

    .line 160
    :cond_2
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 160
    return-object v2

    .line 166
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 163
    :catch_0
    move-exception v2

    .line 164
    .local v2, "e":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .end local v2    # "e":Ljava/io/IOException;
    goto :goto_1

    .line 161
    :catch_1
    move-exception v2

    .line 162
    .local v2, "e":Lorg/xmlpull/v1/XmlPullParserException;
    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    .end local v2    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_1
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 167
    nop

    .line 169
    return-object v3

    .line 166
    :goto_2
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    throw v2
.end method

.method private static getCscFile(I)Ljava/io/FileInputStream;
    .locals 7
    .param p0, "simslot"    # I

    .line 78
    const-string/jumbo v0, "persist.sys.omc_path"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "omcPath":Ljava/lang/String;
    const-string v1, ""

    .line 81
    .local v1, "omcNwPath":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getOmcVersion()D

    move-result-wide v2

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    cmpl-double v2, v2, v4

    const-string/jumbo v3, "persist.sys.omcnw_path"

    if-ltz v2, :cond_1

    const-string/jumbo v2, "persist.radio.multisim.config"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "dsds"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 82
    const/4 v2, 0x1

    if-ne p0, v2, :cond_0

    .line 83
    const-string/jumbo v2, "persist.sys.omcnw_path2"

    invoke-static {v2, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 85
    :cond_0
    invoke-static {v3, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 88
    :cond_1
    invoke-static {v3, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 92
    :goto_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/customer.xml"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .local v2, "customerPath":Ljava/lang/String;
    goto :goto_1

    .line 95
    .end local v2    # "customerPath":Ljava/lang/String;
    :cond_2
    const-string v2, "/system/csc/customer.xml"

    .line 98
    .restart local v2    # "customerPath":Ljava/lang/String;
    :goto_1
    const/4 v3, 0x0

    .line 100
    .local v3, "stream":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v4, Ljava/io/FileInputStream;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v4

    .line 103
    goto :goto_2

    .line 101
    :catch_0
    move-exception v4

    .line 102
    .local v4, "e":Ljava/io/FileNotFoundException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "!! "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CscParser"

    invoke-static {v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    .end local v4    # "e":Ljava/io/FileNotFoundException;
    :goto_2
    return-object v3
.end method

.method public static declared-synchronized getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/ISimManager;

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 756
    if-nez p1, :cond_0

    .line 757
    :try_start_0
    const-string v1, "CscParser"

    const-string v2, "getCscImsSetting : simManager is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 758
    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    .line 761
    :cond_0
    :try_start_1
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimSlotIndex()I

    move-result v1

    .line 762
    .local v1, "simslot":I
    invoke-static {p0, p1}, Lcom/sec/internal/ims/util/CscParser;->getNetworkNames(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Ljava/util/List;

    move-result-object v2

    .line 763
    .local v2, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Ljava/util/List;I)Landroid/content/ContentValues;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v3

    .line 755
    .end local v1    # "simslot":I
    .end local v2    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "simManager":Lcom/sec/internal/ims/imsservice/ISimManager;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getCscImsSetting(Ljava/lang/String;I)Landroid/content/ContentValues;
    .locals 8
    .param p0, "operator"    # Ljava/lang/String;
    .param p1, "simslot"    # I

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 751
    :try_start_0
    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const/4 v7, 0x1

    move-object v1, p0

    move v6, p1

    invoke-static/range {v1 .. v7}, Lcom/sec/internal/ims/util/CscParser;->getNetworkNames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object v1

    .line 752
    .local v1, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v1, p1}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Ljava/util/List;I)Landroid/content/ContentValues;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v2

    .line 750
    .end local v1    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "operator":Ljava/lang/String;
    .end local p1    # "simslot":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static declared-synchronized getCscImsSetting(Ljava/util/List;I)Landroid/content/ContentValues;
    .locals 11
    .param p1, "simslot"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Landroid/content/ContentValues;"
        }
    .end annotation

    .local p0, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 767
    const/4 v1, 0x0

    if-eqz p0, :cond_5

    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_4

    .line 771
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v2

    .line 772
    .local v2, "stream":Ljava/io/FileInputStream;
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 774
    .local v3, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    if-nez v3, :cond_1

    .line 775
    const-string v4, "CscParser"

    const-string v5, "XmlPullParser is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 777
    monitor-exit v0

    return-object v1

    .line 780
    :cond_1
    :try_start_1
    const-string v4, "CustomerData.Settings.IMSSetting.NbSetting"

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 781
    const-string v4, "CscParser"

    const-string v5, "can not find CustomerData.Settings.IMSSetting.NbSetting"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 783
    monitor-exit v0

    return-object v1

    .line 787
    :cond_2
    const/4 v4, 0x0

    .line 792
    .local v4, "setting":Landroid/content/ContentValues;
    const/4 v5, 0x0

    .local v5, "name":Ljava/lang/String;
    move-object v6, v1

    .line 793
    .local v6, "text":Ljava/lang/String;
    :goto_0
    :try_start_2
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v7

    move v8, v7

    .local v8, "event":I
    const/4 v9, 0x1

    if-eq v7, v9, :cond_4

    .line 794
    const/4 v7, 0x2

    if-ne v8, v7, :cond_3

    const-string v7, "Setting"

    .line 795
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 796
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->getSetting(Lorg/xmlpull/v1/XmlPullParser;)Landroid/content/ContentValues;

    move-result-object v7

    move-object v4, v7

    .line 798
    const-string v7, "NetworkName"

    invoke-virtual {v4, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 799
    const-string v7, "CscParser"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "csc ims setting: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 800
    nop

    .line 810
    :try_start_3
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 800
    monitor-exit v0

    return-object v4

    .line 803
    :cond_3
    :try_start_4
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 810
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "text":Ljava/lang/String;
    :cond_4
    :try_start_5
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 811
    goto :goto_2

    .line 810
    .end local v8    # "event":I
    :catchall_0
    move-exception v1

    goto :goto_3

    .line 807
    :catch_0
    move-exception v5

    .line 808
    .local v5, "e":Ljava/io/IOException;
    :try_start_6
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 810
    .end local v5    # "e":Ljava/io/IOException;
    :try_start_7
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_1

    .line 805
    :catch_1
    move-exception v5

    .line 806
    .local v5, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_8
    invoke-virtual {v5}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 810
    .end local v5    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_9
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 811
    :goto_1
    nop

    .line 812
    :goto_2
    monitor-exit v0

    return-object v1

    .line 810
    :goto_3
    :try_start_a
    invoke-static {v2}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 766
    .end local v2    # "stream":Ljava/io/FileInputStream;
    .end local v3    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "setting":Landroid/content/ContentValues;
    .end local p0    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p1    # "simslot":I
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0

    .line 768
    .restart local p0    # "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p1    # "simslot":I
    :cond_5
    :goto_4
    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized getCscImsSettingVersion(I)Ljava/lang/String;
    .locals 7
    .param p0, "simslot"    # I

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 655
    :try_start_0
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v1

    .line 656
    .local v1, "stream":Ljava/io/FileInputStream;
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 657
    .local v2, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v3, 0x0

    .line 659
    .local v3, "versionInCsc":Ljava/lang/String;
    if-nez v2, :cond_0

    .line 660
    const-string v4, "CscParser"

    const-string v5, "XmlPullParser is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 662
    monitor-exit v0

    return-object v3

    .line 665
    :cond_0
    :try_start_1
    const-string v4, "CustomerData.Settings.IMSSetting.Setting.Version"

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 666
    const-string v4, "CscParser"

    const-string v5, "can not find imsSettings"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 668
    monitor-exit v0

    return-object v3

    .line 672
    :cond_1
    :goto_0
    :try_start_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_2

    goto :goto_0

    .line 674
    :cond_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 675
    const-string v4, "CscParser"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCscImsSettingVersion : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 681
    :try_start_3
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v4

    goto :goto_2

    .line 678
    :catch_0
    move-exception v4

    .line 679
    .local v4, "e":Ljava/io/IOException;
    :try_start_4
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 681
    .end local v4    # "e":Ljava/io/IOException;
    :try_start_5
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    .line 676
    :catch_1
    move-exception v4

    .line 677
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_6
    invoke-virtual {v4}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 681
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_7
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 682
    :goto_1
    nop

    .line 684
    monitor-exit v0

    return-object v3

    .line 681
    :goto_2
    :try_start_8
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    throw v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 654
    .end local v1    # "stream":Ljava/io/FileInputStream;
    .end local v2    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v3    # "versionInCsc":Ljava/lang/String;
    .end local p0    # "simslot":I
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getCscSalesCode(I)Ljava/lang/String;
    .locals 5
    .param p0, "simslot"    # I

    .line 386
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v0

    .line 387
    .local v0, "stream":Ljava/io/FileInputStream;
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v1

    .line 389
    .local v1, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const-string v2, "CscParser"

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 390
    const-string v4, "XmlPullParser is null"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 392
    return-object v3

    .line 395
    :cond_0
    const-string v4, "CustomerData.GeneralInfo.SalesCode"

    invoke-static {v1, v4}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 396
    const-string v4, "can not find CustomerData.GeneralInfo.SalesCode"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 398
    return-object v3

    .line 402
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v2

    const/4 v4, 0x4

    if-eq v2, v4, :cond_2

    goto :goto_0

    .line 404
    :cond_2
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 410
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 404
    return-object v2

    .line 410
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 407
    :catch_0
    move-exception v2

    .line 408
    .local v2, "e":Ljava/io/IOException;
    :try_start_1
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .end local v2    # "e":Ljava/io/IOException;
    goto :goto_1

    .line 405
    :catch_1
    move-exception v2

    .line 406
    .local v2, "e":Lorg/xmlpull/v1/XmlPullParserException;
    invoke-virtual {v2}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 410
    .end local v2    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_1
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 411
    nop

    .line 412
    return-object v3

    .line 410
    :goto_2
    invoke-static {v0}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    throw v2
.end method

.method public static getCscVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .param p0, "oldVersion"    # Ljava/lang/String;

    .line 173
    const-string v0, ""

    .line 175
    .local v0, "swConfigPath":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isOmcModel()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 177
    const-string/jumbo v1, "persist.sys.omc_root"

    const-string v2, "/odm/omc"

    invoke-static {v1, v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 178
    .local v1, "omcRoot":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/SW_Configuration.xml"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 179
    .end local v1    # "omcRoot":Ljava/lang/String;
    goto :goto_0

    .line 180
    :cond_0
    const-string v0, "/system/SW_Configuration.xml"

    .line 183
    :goto_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 184
    .local v1, "swConfigFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, "CscParser"

    if-eqz v2, :cond_c

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_a

    .line 189
    :cond_1
    const/4 v2, 0x0

    .line 190
    .local v2, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v4, 0x0

    .line 191
    .local v4, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    const/4 v5, 0x0

    .line 192
    .local v5, "swConfigStream":Ljava/io/FileInputStream;
    const/4 v6, 0x0

    .local v6, "readName":Ljava/lang/String;
    const/4 v7, 0x0

    .line 195
    .local v7, "readVersion":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v8

    move-object v4, v8

    .line 196
    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    .line 197
    invoke-virtual {v4}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v9

    move-object v2, v9

    .line 198
    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v5, v9

    .line 199
    const/4 v9, 0x0

    invoke-interface {v2, v5, v9}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 202
    const/4 v10, 0x0

    .line 203
    .local v9, "text":Ljava/lang/String;
    .local v10, "name":Ljava/lang/String;
    :goto_1
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v11

    move v12, v11

    .local v12, "event":I
    if-eq v11, v8, :cond_7

    .line 204
    const/4 v11, 0x2

    if-eq v12, v11, :cond_5

    const/4 v11, 0x4

    if-eq v12, v11, :cond_2

    goto :goto_3

    .line 209
    :cond_2
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v11

    move-object v9, v11

    .line 210
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_4

    .line 211
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_3

    const-string v11, "CSCName"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    .line 212
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    move-object v6, v11

    goto :goto_2

    .line 213
    :cond_3
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_4

    const-string v11, "CSCVersion"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 214
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    move-object v7, v11

    .line 217
    :cond_4
    :goto_2
    const-string v11, ""

    move-object v10, v11

    .line 218
    goto :goto_3

    .line 206
    :cond_5
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v11

    move-object v10, v11

    .line 207
    nop

    .line 224
    :goto_3
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_6

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_6

    .line 225
    const-string v8, "Found Name and Version"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    goto :goto_4

    .line 229
    :cond_6
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 236
    .end local v9    # "text":Ljava/lang/String;
    .end local v10    # "name":Ljava/lang/String;
    .end local v12    # "event":I
    :cond_7
    :goto_4
    nop

    .line 238
    :try_start_1
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 240
    :goto_5
    goto :goto_6

    .line 239
    :catch_0
    move-exception v3

    goto :goto_5

    .line 236
    :catchall_0
    move-exception v3

    goto :goto_8

    .line 233
    :catch_1
    move-exception v3

    .line 234
    .local v3, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 236
    .end local v3    # "e":Ljava/io/IOException;
    if-eqz v5, :cond_8

    .line 238
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_5

    .line 231
    :catch_2
    move-exception v3

    .line 232
    .local v3, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_4
    invoke-virtual {v3}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 236
    .end local v3    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    if-eqz v5, :cond_8

    .line 238
    :try_start_5
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_5

    .line 244
    :cond_8
    :goto_6
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_7

    .line 248
    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 245
    :cond_a
    :goto_7
    return-object p0

    .line 236
    :goto_8
    if-eqz v5, :cond_b

    .line 238
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 240
    goto :goto_9

    .line 239
    :catch_3
    move-exception v8

    .line 240
    :cond_b
    :goto_9
    throw v3

    .line 185
    .end local v2    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v5    # "swConfigStream":Ljava/io/FileInputStream;
    .end local v6    # "readName":Ljava/lang/String;
    .end local v7    # "readVersion":Ljava/lang/String;
    :cond_c
    :goto_a
    const-string v2, "Can\'t read CSC Version"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    return-object p0
.end method

.method public static declared-synchronized getDefaultImsSetting(Lcom/sec/internal/ims/util/Mno;)Landroid/content/ContentValues;
    .locals 4
    .param p0, "mno"    # Lcom/sec/internal/ims/util/Mno;

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 688
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 690
    .local v1, "defualtImsSettings":Landroid/content/ContentValues;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->OPTUS:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v2, :cond_2

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v2, :cond_2

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isJpn()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 695
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 696
    const-string v2, "Emregencycall_Domain"

    const-string v3, "PS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 699
    :cond_1
    const-string v2, "Emregencycall_Domain"

    const-string v3, "CS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 701
    const-string v2, "Voice_Domain_Preference_EUTRAN"

    const-string v3, "CSVoiceOnly"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 691
    :cond_2
    :goto_0
    const-string v2, "Emregencycall_Domain"

    const-string v3, "PS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 693
    const-string v2, "Voice_Domain_Preference_EUTRAN"

    const-string v3, "IMSPSVoicePreferred"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    :goto_1
    const-string v2, "EnableVoiceoverWIFI"

    const-string v3, "FALSE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 706
    const-string v2, "EnableVoLTEindicator"

    const-string v3, "FALSE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 708
    const-string v2, "SS_CSFBwithIMSerror"

    const-string v3, "FALSE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 709
    const-string v2, "USSD_Domain_Preference"

    const-string v3, "CS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 710
    const-string v2, "SS_Domain_Preference"

    const-string v3, "CS_ALWAYS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 711
    monitor-exit v0

    return-object v1

    .line 687
    .end local v1    # "defualtImsSettings":Landroid/content/ContentValues;
    .end local p0    # "mno":Lcom/sec/internal/ims/util/Mno;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getDisableVoLTEImsSetting(Lcom/sec/internal/ims/util/Mno;Landroid/content/ContentValues;)V
    .locals 3
    .param p0, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p1, "cscImsSettings"    # Landroid/content/ContentValues;

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 953
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->TELSTRA:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->OPTUS:Lcom/sec/internal/ims/util/Mno;

    if-eq p0, v1, :cond_2

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->VODAFONE_AUSTRALIA:Lcom/sec/internal/ims/util/Mno;

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 959
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 961
    const-string v1, "Emregencycall_Domain"

    const-string v2, "PS"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 964
    :cond_1
    const-string v1, "Emregencycall_Domain"

    const-string v2, "CS"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 966
    const-string v1, "Voice_Domain_Preference_EUTRAN"

    const-string v2, "CSVoiceOnly"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 955
    :cond_2
    :goto_0
    const-string v1, "Emregencycall_Domain"

    const-string v2, "PS"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    const-string v1, "Voice_Domain_Preference_EUTRAN"

    const-string v2, "IMSPSVoicePreferred"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 969
    :goto_1
    const-string v1, "EnableVoiceoverWIFI"

    const-string v2, "FALSE"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 971
    const-string v1, "EnableVoLTEindicator"

    const-string v2, "FALSE"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    const-string v1, "SS_CSFBwithIMSerror"

    const-string v2, "FALSE"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 974
    const-string v1, "USSD_Domain_Preference"

    const-string v2, "CS"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 975
    const-string v1, "SS_Domain_Preference"

    const-string v2, "CS_ALWAYS"

    invoke-virtual {p1, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 976
    monitor-exit v0

    return-void

    .line 952
    .end local p0    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local p1    # "cscImsSettings":Landroid/content/ContentValues;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getGcImsSetting()Landroid/content/ContentValues;
    .locals 4

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 729
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 730
    .local v1, "gcImsSettings":Landroid/content/ContentValues;
    const-string v2, "EnableIMS"

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 731
    const-string v2, "EnableRCS"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 732
    const-string v2, "EnableRCSchat"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 733
    monitor-exit v0

    return-object v1

    .line 728
    .end local v1    # "gcImsSettings":Landroid/content/ContentValues;
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getNetworkNames(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Ljava/util/List;
    .locals 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "simManager"    # Lcom/sec/internal/ims/imsservice/ISimManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sec/internal/ims/imsservice/ISimManager;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 420
    if-nez p1, :cond_0

    .line 421
    const-string v0, "CscParser"

    const-string v1, "getNetworkNames : simManager is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    const/4 v0, 0x0

    return-object v0

    .line 425
    :cond_0
    invoke-static {p0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    .line 426
    .local v0, "tm":Lcom/sec/internal/ims/util/os/ITelephonyManager;
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSubscriptionId()I

    move-result v1

    .line 427
    .local v1, "subId":I
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_1

    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimOperatorFromImpi()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    goto :goto_0

    .line 428
    :cond_1
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimOperator()Ljava/lang/String;

    move-result-object v2

    move-object v3, v2

    :goto_0
    nop

    .line 429
    .local v3, "operator":Ljava/lang/String;
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v4, :cond_2

    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getImsiFromImpi()Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    goto :goto_1

    .line 430
    :cond_2
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    :goto_1
    nop

    .line 431
    .local v4, "imsi":Ljava/lang/String;
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGroupIdLevel1(I)Ljava/lang/String;

    move-result-object v2

    .line 432
    .local v2, "gid1":Ljava/lang/String;
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getGid2(I)Ljava/lang/String;

    move-result-object v10

    .line 433
    .local v10, "gid2":Ljava/lang/String;
    invoke-interface {v0, v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v11

    .line 434
    .local v11, "spname":Ljava/lang/String;
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimSlotIndex()I

    move-result v12

    .line 435
    .local v12, "simslot":I
    const/4 v5, 0x0

    .line 436
    .local v5, "onlyMccmnc":Z
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "FF"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 437
    :cond_3
    invoke-interface {p1}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/util/Mno;->isUSA()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 438
    const/4 v5, 0x1

    move v13, v5

    goto :goto_2

    .line 440
    :cond_4
    move v13, v5

    .end local v5    # "onlyMccmnc":Z
    .local v13, "onlyMccmnc":Z
    :goto_2
    move-object v5, v2

    move-object v6, v10

    move-object v7, v11

    move v8, v12

    move v9, v13

    invoke-static/range {v3 .. v9}, Lcom/sec/internal/ims/util/CscParser;->getNetworkNames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object v5

    return-object v5
.end method

.method public static getNetworkNames(Ljava/lang/String;I)Ljava/util/List;
    .locals 7
    .param p0, "operator"    # Ljava/lang/String;
    .param p1, "simslot"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 416
    const-string v1, ""

    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    const/4 v6, 0x1

    move-object v0, p0

    move v5, p1

    invoke-static/range {v0 .. v6}, Lcom/sec/internal/ims/util/CscParser;->getNetworkNames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private static getNetworkNames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Ljava/util/List;
    .locals 21
    .param p0, "operator"    # Ljava/lang/String;
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "gid1"    # Ljava/lang/String;
    .param p3, "gid2"    # Ljava/lang/String;
    .param p4, "spname"    # Ljava/lang/String;
    .param p5, "simslot"    # I
    .param p6, "onlymccmnc"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 446
    move-object/from16 v1, p1

    const-string v2, ""

    invoke-static/range {p5 .. p5}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v3

    .line 447
    .local v3, "stream":Ljava/io/FileInputStream;
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v4

    .line 449
    .local v4, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v0, 0x0

    const-string v5, "CscParser"

    if-nez v4, :cond_0

    .line 450
    const-string v2, "XmlPullParser is null"

    invoke-static {v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 452
    return-object v0

    .line 455
    :cond_0
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 456
    .local v6, "names":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 458
    .local v7, "spNameFiltered":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v8, "CustomerData.GeneralInfo.NetworkInfo"

    invoke-static {v4, v8}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 459
    const-string v2, "can not find CustomerData.GeneralInfo.NetworkInfo"

    invoke-static {v5, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 461
    return-object v0

    .line 465
    :cond_1
    if-eqz v1, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v8

    if-gt v0, v8, :cond_2

    goto :goto_0

    .line 468
    :cond_2
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .local v0, "subset":Ljava/lang/String;
    goto :goto_1

    .line 466
    .end local v0    # "subset":Ljava/lang/String;
    :cond_3
    :goto_0
    const-string v0, ""

    move-object v8, v0

    .line 473
    .local v8, "subset":Ljava/lang/String;
    :goto_1
    const/4 v0, 0x0

    .line 474
    .local v0, "name":Ljava/lang/String;
    const/4 v9, 0x0

    .line 475
    .local v9, "cscMccmnc":Ljava/lang/String;
    const/4 v10, 0x0

    .line 476
    .local v10, "networkName":Ljava/lang/String;
    const/4 v11, 0x1

    move-object v12, v2

    .line 477
    .local v12, "cscSubset":Ljava/lang/String;
    const/4 v13, 0x0

    .line 478
    .local v13, "hexadecimalType":Z
    move-object v14, v2

    .line 479
    .local v14, "cscGid1":Ljava/lang/String;
    move-object v15, v2

    .line 480
    .local v15, "cscGid2":Ljava/lang/String;
    move-object/from16 v16, v2

    move-object/from16 v18, p4

    move-object/from16 v17, v16

    move-object/from16 v16, v15

    move-object v15, v14

    move v14, v13

    move-object v13, v12

    move-object v12, v10

    move-object v10, v9

    move-object v9, v0

    .line 482
    .end local v0    # "name":Ljava/lang/String;
    .end local p4    # "spname":Ljava/lang/String;
    .local v9, "name":Ljava/lang/String;
    .local v10, "cscMccmnc":Ljava/lang/String;
    .local v12, "networkName":Ljava/lang/String;
    .local v13, "cscSubset":Ljava/lang/String;
    .local v14, "hexadecimalType":Z
    .local v15, "cscGid1":Ljava/lang/String;
    .local v16, "cscGid2":Ljava/lang/String;
    .local v17, "cscSpname":Ljava/lang/String;
    .local v18, "spname":Ljava/lang/String;
    :goto_2
    :try_start_0
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_17
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_16
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    move/from16 p4, v0

    .local p4, "event":I
    if-eq v0, v11, :cond_29

    .line 483
    const/4 v0, 0x2

    move/from16 v11, p4

    .end local p4    # "event":I
    .local v11, "event":I
    if-ne v11, v0, :cond_12

    .line 484
    :try_start_1
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 485
    const-string v0, "MCCMNC"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_5

    .line 486
    :goto_3
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_4

    goto :goto_3

    .line 487
    :cond_4
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto :goto_2

    .line 488
    :cond_5
    const-string v0, "SPCode"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 489
    :goto_4
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_6

    goto :goto_4

    .line 490
    :cond_6
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto :goto_2

    .line 491
    :cond_7
    const-string v0, "CodeType"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 492
    :goto_5
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_8

    goto :goto_5

    .line 493
    :cond_8
    const-string v0, "HEX"

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 494
    const/4 v14, 0x1

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto :goto_2

    .line 496
    :cond_9
    const-string v0, "SubsetCode"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 497
    :goto_6
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_a

    goto :goto_6

    .line 498
    :cond_a
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 499
    :cond_b
    const-string v0, "Gid2"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 500
    :goto_7
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_c

    goto :goto_7

    .line 501
    :cond_c
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 502
    :cond_d
    const-string v0, "Spname"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 503
    :goto_8
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_e

    goto :goto_8

    .line 504
    :cond_e
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 505
    :cond_f
    const-string v0, "NetworkName"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 506
    :goto_9
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v0

    if-eq v0, v1, :cond_10

    goto :goto_9

    .line 507
    :cond_10
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v12, v0

    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 482
    .end local v11    # "event":I
    :cond_11
    move-object/from16 v1, p1

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 615
    .end local v9    # "name":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v15    # "cscGid1":Ljava/lang/String;
    .end local v16    # "cscGid2":Ljava/lang/String;
    .end local v17    # "cscSpname":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_19

    .line 612
    :catch_0
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_15

    .line 610
    :catch_1
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_16

    .line 509
    .restart local v9    # "name":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v11    # "event":I
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .restart local v15    # "cscGid1":Ljava/lang/String;
    .restart local v16    # "cscGid2":Ljava/lang/String;
    .restart local v17    # "cscSpname":Ljava/lang/String;
    :cond_12
    const/4 v0, 0x3

    if-ne v11, v0, :cond_27

    .line 510
    :try_start_2
    const-string v0, "NetworkInfo"

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_17
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_16
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    if-eqz v0, :cond_26

    .line 511
    if-nez v14, :cond_13

    .line 513
    :try_start_3
    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 514
    .local v0, "num":I
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, v1

    .line 518
    .end local v15    # "cscGid1":Ljava/lang/String;
    .local v0, "cscGid1":Ljava/lang/String;
    goto :goto_a

    .line 515
    .end local v0    # "cscGid1":Ljava/lang/String;
    .restart local v15    # "cscGid1":Ljava/lang/String;
    :catch_2
    move-exception v0

    .line 517
    .local v0, "ne":Ljava/lang/NumberFormatException;
    move-object v1, v2

    .line 520
    .end local v0    # "ne":Ljava/lang/NumberFormatException;
    .end local v15    # "cscGid1":Ljava/lang/String;
    .local v1, "cscGid1":Ljava/lang/String;
    :goto_a
    :try_start_4
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 521
    .local v0, "num":I
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v15
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v0, v15

    .line 525
    .end local v16    # "cscGid2":Ljava/lang/String;
    .local v0, "cscGid2":Ljava/lang/String;
    move-object v15, v1

    goto :goto_b

    .line 522
    .end local v0    # "cscGid2":Ljava/lang/String;
    .restart local v16    # "cscGid2":Ljava/lang/String;
    :catch_3
    move-exception v0

    .line 524
    .local v0, "ne":Ljava/lang/NumberFormatException;
    move-object v15, v2

    move-object v0, v15

    move-object v15, v1

    .end local v16    # "cscGid2":Ljava/lang/String;
    .local v15, "cscGid2":Ljava/lang/String;
    goto :goto_b

    .line 511
    .end local v0    # "ne":Ljava/lang/NumberFormatException;
    .end local v1    # "cscGid1":Ljava/lang/String;
    .local v15, "cscGid1":Ljava/lang/String;
    .restart local v16    # "cscGid2":Ljava/lang/String;
    :cond_13
    move-object/from16 v0, v16

    .line 528
    .end local v16    # "cscGid2":Ljava/lang/String;
    .local v0, "cscGid2":Ljava/lang/String;
    :goto_b
    const-string v1, ", networkName: "

    move-object/from16 p4, v9

    .end local v9    # "name":Ljava/lang/String;
    .local p4, "name":Ljava/lang/String;
    const-string v9, "mccmnc: "

    if-eqz p6, :cond_14

    .line 529
    move/from16 v19, v11

    .end local v11    # "event":I
    .local v19, "event":I
    :try_start_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v1, v17

    goto :goto_c

    .line 531
    .end local v19    # "event":I
    .restart local v11    # "event":I
    :cond_14
    move/from16 v19, v11

    .end local v11    # "event":I
    .restart local v19    # "event":I
    :try_start_6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", subset: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", gid1: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", gid2: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", spname: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v17

    .end local v17    # "cscSpname":Ljava/lang/String;
    .local v1, "cscSpname":Ljava/lang/String;
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    :goto_c
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_25

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_15

    .line 537
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_12

    .line 541
    :cond_15
    const-string v9, "00101"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    const-string v9, "001001"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    const-string v9, "001010"

    .line 542
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23

    const-string v9, "00101f"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23

    const-string v9, "99999"

    .line 543
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_22

    const-string v9, "45001"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    .line 544
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_12

    .line 547
    :cond_16
    move-object/from16 v9, p0

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11
    :try_end_6
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_6} :catch_17
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_16
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    if-eqz v11, :cond_20

    .line 548
    if-eqz p6, :cond_17

    .line 549
    :try_start_7
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_7
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_10

    .line 551
    :cond_17
    :try_start_8
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_8
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_8 .. :try_end_8} :catch_17
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_16
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    if-nez v11, :cond_18

    :try_start_9
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_18

    .line 552
    invoke-virtual {v8, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_18

    .line 553
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 554
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_9
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 555
    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    goto/16 :goto_13

    .line 557
    :cond_18
    :try_start_a
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_a} :catch_17
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_16
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    move-object/from16 v17, v5

    const-string v5, "^0+(?!$)"

    if-nez v11, :cond_1a

    :try_start_b
    invoke-static/range {p2 .. p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_b .. :try_end_b} :catch_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_a
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    if-nez v11, :cond_1a

    .line 559
    :try_start_c
    invoke-virtual {v15, v5, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_c .. :try_end_c} :catch_9
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_8
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 560
    .end local v15    # "cscGid1":Ljava/lang/String;
    .local v11, "cscGid1":Ljava/lang/String;
    move-object/from16 v15, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .local v15, "gid1":Ljava/lang/String;
    :try_start_d
    invoke-virtual {v15, v5, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v15, v16

    .line 562
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_19

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16
    :try_end_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_d .. :try_end_d} :catch_7
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_6
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    if-nez v16, :cond_19

    .line 563
    move-object/from16 v20, v8

    .end local v8    # "subset":Ljava/lang/String;
    .local v20, "subset":Ljava/lang/String;
    :try_start_e
    invoke-virtual {v15}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1b

    .line 564
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 565
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_e
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_e .. :try_end_e} :catch_5
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_4
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 566
    move-object/from16 v9, p3

    goto/16 :goto_14

    .line 615
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v11    # "cscGid1":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v19    # "event":I
    .end local p4    # "name":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    goto/16 :goto_19

    .line 612
    :catch_4
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    goto/16 :goto_15

    .line 610
    :catch_5
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    goto/16 :goto_16

    .line 562
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v0    # "cscGid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v11    # "cscGid1":Ljava/lang/String;
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .restart local v19    # "event":I
    .restart local p4    # "name":Ljava/lang/String;
    :cond_19
    move-object/from16 v20, v8

    .end local v8    # "subset":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_d

    .line 615
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v11    # "cscGid1":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v19    # "event":I
    .end local v20    # "subset":Ljava/lang/String;
    .end local p4    # "name":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_19

    .line 612
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_15

    .line 610
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_16

    .line 615
    .end local v15    # "gid1":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object/from16 v15, p2

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .restart local v15    # "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_19

    .line 612
    .end local v15    # "gid1":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object/from16 v15, p2

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .restart local v15    # "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_15

    .line 610
    .end local v15    # "gid1":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catch_9
    move-exception v0

    move-object/from16 v15, p2

    move-object/from16 v20, v8

    move-object/from16 v9, p3

    move-object v8, v15

    .end local v8    # "subset":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .restart local v15    # "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_16

    .line 615
    .end local v15    # "gid1":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v8    # "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .end local p2    # "gid1":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_19

    .line 612
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catch_a
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .end local p2    # "gid1":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_15

    .line 610
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    :catch_b
    move-exception v0

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .end local p2    # "gid1":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto/16 :goto_16

    .line 557
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v0    # "cscGid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .local v15, "cscGid1":Ljava/lang/String;
    .restart local v19    # "event":I
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p4    # "name":Ljava/lang/String;
    :cond_1a
    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .line 569
    .end local p2    # "gid1":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    move-object v11, v15

    move-object v15, v8

    .end local v8    # "gid1":Ljava/lang/String;
    .restart local v11    # "cscGid1":Ljava/lang/String;
    .local v15, "gid1":Ljava/lang/String;
    :cond_1b
    :goto_d
    :try_start_f
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1d

    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1d

    .line 571
    invoke-virtual {v0, v5, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_f .. :try_end_f} :catch_13
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_12
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    move-object v0, v8

    .line 572
    move-object/from16 v9, p3

    .end local p3    # "gid2":Ljava/lang/String;
    .local v9, "gid2":Ljava/lang/String;
    :try_start_10
    invoke-virtual {v9, v5, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_10
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_10 .. :try_end_10} :catch_11
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 574
    .end local v9    # "gid2":Ljava/lang/String;
    .local v5, "gid2":Ljava/lang/String;
    :try_start_11
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1c

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1c

    .line 575
    invoke-virtual {v5}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 576
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 577
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_11
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_11 .. :try_end_11} :catch_d
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_c
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 578
    move-object v9, v5

    goto/16 :goto_14

    .line 581
    :cond_1c
    move-object v9, v5

    goto :goto_e

    .line 615
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v11    # "cscGid1":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v19    # "event":I
    .end local p4    # "name":Ljava/lang/String;
    :catchall_5
    move-exception v0

    move-object v9, v5

    move-object v8, v15

    goto/16 :goto_19

    .line 612
    :catch_c
    move-exception v0

    move-object v9, v5

    move-object v8, v15

    goto/16 :goto_15

    .line 610
    :catch_d
    move-exception v0

    move-object v9, v5

    move-object v8, v15

    goto/16 :goto_16

    .line 569
    .end local v5    # "gid2":Ljava/lang/String;
    .restart local v0    # "cscGid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v11    # "cscGid1":Ljava/lang/String;
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .restart local v19    # "event":I
    .restart local p3    # "gid2":Ljava/lang/String;
    .restart local p4    # "name":Ljava/lang/String;
    :cond_1d
    move-object/from16 v9, p3

    .line 581
    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    :goto_e
    :try_start_12
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1f

    invoke-static/range {v18 .. v18}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1f

    .line 582
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    move-object v1, v5

    .line 583
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5
    :try_end_12
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12 .. :try_end_12} :catch_11
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_10
    .catchall {:try_start_12 .. :try_end_12} :catchall_7

    .line 585
    .end local v18    # "spname":Ljava/lang/String;
    .local v5, "spname":Ljava/lang/String;
    :try_start_13
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1e

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_1e

    .line 586
    invoke-virtual {v5, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1e

    .line 587
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 588
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_13
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_13 .. :try_end_13} :catch_f
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_e
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    .line 589
    move-object/from16 v18, v5

    goto/16 :goto_14

    .line 593
    :cond_1e
    move-object/from16 v18, v5

    goto :goto_f

    .line 615
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v11    # "cscGid1":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v19    # "event":I
    .end local p4    # "name":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object/from16 v18, v5

    move-object v8, v15

    goto/16 :goto_19

    .line 612
    :catch_e
    move-exception v0

    move-object/from16 v18, v5

    move-object v8, v15

    goto/16 :goto_15

    .line 610
    :catch_f
    move-exception v0

    move-object/from16 v18, v5

    move-object v8, v15

    goto/16 :goto_16

    .line 593
    .end local v5    # "spname":Ljava/lang/String;
    .restart local v0    # "cscGid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v11    # "cscGid1":Ljava/lang/String;
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .restart local v18    # "spname":Ljava/lang/String;
    .restart local v19    # "event":I
    .restart local p4    # "name":Ljava/lang/String;
    :cond_1f
    :goto_f
    :try_start_14
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_21

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_21

    .line 594
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 597
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_21

    .line 598
    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_14
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_14 .. :try_end_14} :catch_11
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_10
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    goto :goto_11

    .line 615
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v11    # "cscGid1":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v19    # "event":I
    .end local p4    # "name":Ljava/lang/String;
    :catchall_7
    move-exception v0

    move-object v8, v15

    goto/16 :goto_19

    .line 612
    :catch_10
    move-exception v0

    move-object v8, v15

    goto/16 :goto_15

    .line 610
    :catch_11
    move-exception v0

    move-object v8, v15

    goto/16 :goto_16

    .line 615
    .end local v9    # "gid2":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catchall_8
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    goto/16 :goto_19

    .line 612
    .end local v9    # "gid2":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catch_12
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    goto/16 :goto_15

    .line 610
    .end local v9    # "gid2":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catch_13
    move-exception v0

    move-object/from16 v9, p3

    move-object v8, v15

    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    goto/16 :goto_16

    .line 547
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .restart local v0    # "cscGid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .local v15, "cscGid1":Ljava/lang/String;
    .restart local v19    # "event":I
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    .restart local p4    # "name":Ljava/lang/String;
    :cond_20
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .line 603
    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    :goto_10
    move-object v11, v15

    move-object v15, v8

    .end local v8    # "gid1":Ljava/lang/String;
    .restart local v11    # "cscGid1":Ljava/lang/String;
    .local v15, "gid1":Ljava/lang/String;
    :cond_21
    :goto_11
    move-object v1, v2

    move-object/from16 v16, v2

    .end local v0    # "cscGid2":Ljava/lang/String;
    .restart local v16    # "cscGid2":Ljava/lang/String;
    move-object v0, v2

    .end local v11    # "cscGid1":Ljava/lang/String;
    .local v0, "cscGid1":Ljava/lang/String;
    move-object v13, v2

    move-object v10, v2

    move-object v12, v2

    .line 604
    const/4 v14, 0x0

    move-object/from16 p3, v9

    move-object/from16 p2, v15

    move-object/from16 v5, v17

    move-object/from16 v8, v20

    const/4 v11, 0x1

    move-object/from16 v9, p4

    move-object v15, v0

    move-object/from16 v17, v1

    move-object/from16 v1, p1

    goto/16 :goto_2

    .line 543
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v16    # "cscGid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v0, "cscGid2":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .local v15, "cscGid1":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_22
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_12

    .line 542
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_23
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_12

    .line 541
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_24
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_12

    .line 536
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_25
    move-object/from16 v9, p3

    move-object/from16 v17, v5

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .line 482
    .end local v19    # "event":I
    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    :goto_12
    move-object/from16 v16, v0

    move-object/from16 p2, v8

    move-object/from16 p3, v9

    move-object/from16 v5, v17

    move-object/from16 v8, v20

    const/4 v11, 0x1

    move-object/from16 v9, p4

    move-object/from16 v17, v1

    move-object/from16 v1, p1

    goto/16 :goto_2

    .line 605
    .end local v0    # "cscGid2":Ljava/lang/String;
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .end local p4    # "name":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .local v9, "name":Ljava/lang/String;
    .local v11, "event":I
    .restart local v16    # "cscGid2":Ljava/lang/String;
    .restart local v17    # "cscSpname":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_26
    move-object/from16 v20, v8

    move-object/from16 p4, v9

    move/from16 v19, v11

    move-object/from16 v1, v17

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v17, v5

    .end local v11    # "event":I
    .end local v17    # "cscSpname":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .local v9, "gid2":Ljava/lang/String;
    .restart local v19    # "event":I
    .restart local v20    # "subset":Ljava/lang/String;
    .restart local p4    # "name":Ljava/lang/String;
    :try_start_15
    const-string v0, "GeneralInfo"

    invoke-interface {v4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_15
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_15 .. :try_end_15} :catch_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_14
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    if-eqz v0, :cond_28

    .line 606
    goto :goto_13

    .line 612
    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v15    # "cscGid1":Ljava/lang/String;
    .end local v16    # "cscGid2":Ljava/lang/String;
    .end local v19    # "event":I
    .end local p4    # "name":Ljava/lang/String;
    :catch_14
    move-exception v0

    goto :goto_15

    .line 610
    :catch_15
    move-exception v0

    goto :goto_16

    .line 509
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .local v9, "name":Ljava/lang/String;
    .restart local v10    # "cscMccmnc":Ljava/lang/String;
    .restart local v11    # "event":I
    .restart local v12    # "networkName":Ljava/lang/String;
    .restart local v13    # "cscSubset":Ljava/lang/String;
    .restart local v14    # "hexadecimalType":Z
    .restart local v15    # "cscGid1":Ljava/lang/String;
    .restart local v16    # "cscGid2":Ljava/lang/String;
    .restart local v17    # "cscSpname":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :cond_27
    move-object/from16 v20, v8

    move-object/from16 p4, v9

    move/from16 v19, v11

    move-object/from16 v1, v17

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v17, v5

    .line 482
    .end local v11    # "event":I
    .end local v17    # "cscSpname":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .restart local v1    # "cscSpname":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .local v9, "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    .restart local p4    # "name":Ljava/lang/String;
    :cond_28
    move-object/from16 p2, v8

    move-object/from16 p3, v9

    move-object/from16 v5, v17

    move-object/from16 v8, v20

    const/4 v11, 0x1

    move-object/from16 v9, p4

    move-object/from16 v17, v1

    move-object/from16 v1, p1

    goto/16 :goto_2

    .end local v1    # "cscSpname":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .local v9, "name":Ljava/lang/String;
    .restart local v17    # "cscSpname":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    .local p4, "event":I
    :cond_29
    move/from16 v19, p4

    move-object/from16 v20, v8

    move-object/from16 p4, v9

    move-object/from16 v1, v17

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    .line 615
    .end local v10    # "cscMccmnc":Ljava/lang/String;
    .end local v12    # "networkName":Ljava/lang/String;
    .end local v13    # "cscSubset":Ljava/lang/String;
    .end local v14    # "hexadecimalType":Z
    .end local v15    # "cscGid1":Ljava/lang/String;
    .end local v16    # "cscGid2":Ljava/lang/String;
    .end local v17    # "cscSpname":Ljava/lang/String;
    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .end local p4    # "event":I
    .local v8, "gid1":Ljava/lang/String;
    .local v9, "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    :goto_13
    move-object v15, v8

    .end local v8    # "gid1":Ljava/lang/String;
    .local v15, "gid1":Ljava/lang/String;
    :goto_14
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 616
    move-object v8, v15

    goto :goto_18

    .line 615
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v15    # "gid1":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_19

    .line 612
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catch_16
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_15

    .line 610
    .end local v9    # "gid2":Ljava/lang/String;
    .end local v20    # "subset":Ljava/lang/String;
    .local v8, "subset":Ljava/lang/String;
    .restart local p2    # "gid1":Ljava/lang/String;
    .restart local p3    # "gid2":Ljava/lang/String;
    :catch_17
    move-exception v0

    move-object/from16 v9, p3

    move-object/from16 v20, v8

    move-object/from16 v8, p2

    .end local p2    # "gid1":Ljava/lang/String;
    .end local p3    # "gid2":Ljava/lang/String;
    .local v8, "gid1":Ljava/lang/String;
    .restart local v9    # "gid2":Ljava/lang/String;
    .restart local v20    # "subset":Ljava/lang/String;
    goto :goto_16

    .line 613
    .local v0, "e":Ljava/io/IOException;
    :goto_15
    :try_start_16
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_17

    .line 611
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_16
    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    .line 615
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_17
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    .line 616
    nop

    .line 618
    :goto_18
    if-eqz p6, :cond_2a

    .line 619
    return-object v6

    .line 622
    :cond_2a
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2b

    .line 623
    return-object v7

    .line 625
    :cond_2b
    return-object v6

    .line 615
    :catchall_a
    move-exception v0

    :goto_19
    invoke-static {v3}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V

    throw v0
.end method

.method public static getOmcInfoVersion(Ljava/lang/String;I)Ljava/lang/String;
    .locals 14
    .param p0, "oldVersion"    # Ljava/lang/String;
    .param p1, "simslot"    # I

    .line 252
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->isOmcModel()Z

    move-result v0

    if-nez v0, :cond_0

    .line 253
    return-object p0

    .line 256
    :cond_0
    const-string/jumbo v0, "persist.sys.omc_path"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 257
    .local v0, "omcPath":Ljava/lang/String;
    const-string v1, ""

    .line 259
    .local v1, "omcNwPath":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/util/OmcCode;->getOmcVersion()D

    move-result-wide v2

    const-wide/high16 v4, 0x4014000000000000L    # 5.0

    cmpl-double v2, v2, v4

    const-string/jumbo v3, "persist.sys.omcnw_path"

    const/4 v4, 0x1

    if-ltz v2, :cond_2

    const-string/jumbo v2, "persist.radio.multisim.config"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "dsds"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 260
    if-ne p1, v4, :cond_1

    .line 261
    const-string/jumbo v2, "persist.sys.omcnw_path2"

    invoke-static {v2, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 263
    :cond_1
    invoke-static {v3, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 266
    :cond_2
    invoke-static {v3, v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 269
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/omc.info"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 270
    .local v2, "omcInfoPath":Ljava/lang/String;
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 272
    .local v3, "omcinfoFile":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    const-string v6, "CscParser"

    if-eqz v5, :cond_c

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_8

    .line 277
    :cond_3
    const/4 v5, 0x0

    .line 278
    .local v5, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v7, 0x0

    .line 279
    .local v7, "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    const/4 v8, 0x0

    .line 280
    .local v8, "omcInfoStream":Ljava/io/FileInputStream;
    const/4 v9, 0x0

    .line 283
    .local v9, "readVersion":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v10

    move-object v7, v10

    .line 284
    invoke-virtual {v7, v4}, Lorg/xmlpull/v1/XmlPullParserFactory;->setNamespaceAware(Z)V

    .line 285
    invoke-virtual {v7}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v10

    move-object v5, v10

    .line 286
    new-instance v10, Ljava/io/FileInputStream;

    invoke-direct {v10, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    move-object v8, v10

    .line 287
    const/4 v10, 0x0

    invoke-interface {v5, v8, v10}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 290
    const/4 v11, 0x0

    .line 291
    .local v10, "text":Ljava/lang/String;
    .local v11, "name":Ljava/lang/String;
    :goto_1
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v12

    move v13, v12

    .local v13, "event":I
    if-eq v12, v4, :cond_8

    .line 292
    const/4 v12, 0x2

    if-eq v13, v12, :cond_6

    const/4 v12, 0x4

    if-eq v13, v12, :cond_4

    goto :goto_2

    .line 297
    :cond_4
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v12

    move-object v10, v12

    .line 298
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_5

    .line 299
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_5

    const-string/jumbo v12, "version"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    .line 300
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    move-object v9, v12

    .line 303
    :cond_5
    const-string v12, ""

    move-object v11, v12

    .line 304
    goto :goto_2

    .line 294
    :cond_6
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v12

    move-object v11, v12

    .line 295
    nop

    .line 310
    :goto_2
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7

    .line 311
    const-string v4, "Found OMC Version"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    goto :goto_3

    .line 315
    :cond_7
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 322
    .end local v10    # "text":Ljava/lang/String;
    .end local v11    # "name":Ljava/lang/String;
    .end local v13    # "event":I
    :cond_8
    :goto_3
    nop

    .line 324
    :try_start_1
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 326
    :goto_4
    goto :goto_5

    .line 325
    :catch_0
    move-exception v4

    goto :goto_4

    .line 322
    :catchall_0
    move-exception v4

    goto :goto_6

    .line 319
    :catch_1
    move-exception v4

    .line 320
    .local v4, "e":Ljava/io/IOException;
    :try_start_2
    invoke-virtual {v4}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 322
    .end local v4    # "e":Ljava/io/IOException;
    if-eqz v8, :cond_9

    .line 324
    :try_start_3
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    .line 317
    :catch_2
    move-exception v4

    .line 318
    .local v4, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_4
    invoke-virtual {v4}, Lorg/xmlpull/v1/XmlPullParserException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 322
    .end local v4    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    if-eqz v8, :cond_9

    .line 324
    :try_start_5
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_4

    .line 330
    :cond_9
    :goto_5
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    .line 331
    return-object p0

    .line 334
    :cond_a
    return-object v9

    .line 322
    :goto_6
    if-eqz v8, :cond_b

    .line 324
    :try_start_6
    invoke-virtual {v8}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    .line 326
    goto :goto_7

    .line 325
    :catch_3
    move-exception v6

    .line 326
    :cond_b
    :goto_7
    throw v4

    .line 273
    .end local v5    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v7    # "factory":Lorg/xmlpull/v1/XmlPullParserFactory;
    .end local v8    # "omcInfoStream":Ljava/io/FileInputStream;
    .end local v9    # "readVersion":Ljava/lang/String;
    :cond_c
    :goto_8
    const-string v4, "Can\'t read OMC Version"

    invoke-static {v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    return-object p0
.end method

.method private static getSetting(Lorg/xmlpull/v1/XmlPullParser;)Landroid/content/ContentValues;
    .locals 6
    .param p0, "xpp"    # Lorg/xmlpull/v1/XmlPullParser;

    .line 816
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 819
    .local v0, "setting":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .local v1, "name":Ljava/lang/String;
    const/4 v2, 0x0

    .line 820
    .local v2, "text":Ljava/lang/String;
    :goto_0
    :try_start_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    move v4, v3

    .local v4, "event":I
    const/4 v5, 0x1

    if-eq v3, v5, :cond_3

    .line 821
    const/4 v3, 0x2

    if-ne v4, v3, :cond_0

    .line 822
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    goto :goto_1

    .line 823
    :cond_0
    const/4 v3, 0x3

    if-ne v4, v3, :cond_1

    .line 824
    const-string v3, "Setting"

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 825
    goto :goto_2

    .line 827
    :cond_1
    const/4 v3, 0x4

    if-ne v4, v3, :cond_2

    .line 828
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 829
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 830
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 833
    :cond_2
    :goto_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 837
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "text":Ljava/lang/String;
    .end local v4    # "event":I
    :catch_0
    move-exception v1

    .line 838
    .local v1, "e":Ljava/io/IOException;
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    .line 835
    .end local v1    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v1

    .line 839
    :cond_3
    :goto_2
    nop

    .line 840
    :goto_3
    return-object v0
.end method

.method public static declared-synchronized getSimMobilityImsSettings()Landroid/content/ContentValues;
    .locals 8

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 737
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 738
    .local v1, "simMobilitySettings":Landroid/content/ContentValues;
    const-string v2, "EnableIMS"

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 740
    invoke-static {}, Lcom/sec/internal/ims/util/CscParser$CustomerSettingTable;->getCscImsSettingServiceSwitchTable()Ljava/util/HashMap;

    move-result-object v2

    .line 741
    .local v2, "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 742
    .local v4, "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 743
    .local v6, "cscField":Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 744
    .end local v6    # "cscField":Ljava/lang/String;
    goto :goto_0

    .line 745
    :cond_0
    const-string v5, "EnableVoiceoverWIFI"

    .line 746
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    .line 745
    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 747
    monitor-exit v0

    return-object v1

    .line 736
    .end local v1    # "simMobilitySettings":Landroid/content/ContentValues;
    .end local v2    # "switchMappingTable":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "mappingTableKey":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized getXasImsSetting()Landroid/content/ContentValues;
    .locals 4

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 715
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 716
    .local v1, "xasImsSettings":Landroid/content/ContentValues;
    const-string v2, "EnableIMS"

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 717
    const-string v2, "EnableVoLTE"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    const-string v2, "EnableVoiceoverWIFI"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    const-string v2, "Voice_Domain_Preference_EUTRAN"

    const-string v3, "imspsvoicepreferred"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    const-string v2, "Emregencycall_Domain"

    const-string v3, "PS"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 721
    const-string v2, "SS_Domain_Preference"

    const-string/jumbo v3, "ps_only_psregied"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 722
    const-string v2, "EnableSMSoverIP"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 723
    const-string v2, "EnableRCS"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 724
    const-string v2, "EnableRCSchat"

    const-string v3, "TRUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 725
    monitor-exit v0

    return-object v1

    .line 714
    .end local v1    # "xasImsSettings":Landroid/content/ContentValues;
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized hasImsSetting(I)Z
    .locals 6
    .param p0, "simslot"    # I

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 636
    :try_start_0
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->getCscFile(I)Ljava/io/FileInputStream;

    move-result-object v1

    .line 637
    .local v1, "stream":Ljava/io/FileInputStream;
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->getCscCustomerParser(Ljava/io/FileInputStream;)Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v2

    .line 638
    .local v2, "xpp":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v3, 0x0

    .line 640
    .local v3, "result":Z
    if-nez v2, :cond_0

    .line 641
    const-string v4, "CscParser"

    const-string v5, "XmlPullParser is null"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 643
    :cond_0
    const-string v4, "CustomerData.Settings.IMSSetting.NbSetting"

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/CscParser;->search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 644
    const-string v4, "CscParser"

    const-string v5, "find imsSettings"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    const/4 v3, 0x1

    .line 649
    :cond_1
    :goto_0
    invoke-static {v1}, Lcom/sec/internal/ims/util/CscParser;->closeFileInputStream(Ljava/io/FileInputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 651
    monitor-exit v0

    return v3

    .line 635
    .end local v1    # "stream":Ljava/io/FileInputStream;
    .end local v2    # "xpp":Lorg/xmlpull/v1/XmlPullParser;
    .end local v3    # "result":Z
    .end local p0    # "simslot":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized isCscChanged(Landroid/content/Context;I)Z
    .locals 14
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "simslot"    # I

    const-class v0, Lcom/sec/internal/ims/util/CscParser;

    monitor-enter v0

    .line 338
    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 339
    monitor-exit v0

    return v1

    .line 342
    :cond_0
    :try_start_0
    sget-object v2, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    .line 343
    sget-object v1, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 346
    :cond_1
    :try_start_1
    const-string v2, "CSC_INFO_PREF"

    invoke-static {p1, p0, v2, v1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getSharedPref(ILandroid/content/Context;Ljava/lang/String;IZ)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 349
    .local v2, "pref":Landroid/content/SharedPreferences;
    const-string v3, "csc.key.edition"

    const-string/jumbo v4, "unknown"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 350
    .local v3, "oldCscEdition":Ljava/lang/String;
    const-string v4, "csc.key.version"

    const-string/jumbo v5, "unknown"

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 351
    .local v4, "oldCscVersion":Ljava/lang/String;
    const-string v5, "csc.key.salescode"

    const-string/jumbo v6, "unknown"

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 352
    .local v5, "oldCscSalesCode":Ljava/lang/String;
    const-string v6, "omc.key.version"

    const-string/jumbo v7, "unknown"

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 354
    .local v6, "oldOmcVersion":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/util/CscParser;->getCscEdition(I)Ljava/lang/String;

    move-result-object v7

    .line 355
    .local v7, "newCscEdition":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/util/CscParser;->getCscVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 356
    .local v8, "newCscVersion":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/util/CscParser;->getCscSalesCode(I)Ljava/lang/String;

    move-result-object v9

    .line 357
    .local v9, "newCscSalesCode":Ljava/lang/String;
    invoke-static {v6, p1}, Lcom/sec/internal/ims/util/CscParser;->getOmcInfoVersion(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 359
    .local v10, "newOmcVersion":Ljava/lang/String;
    const-string v11, "CscParser"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "old edition : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " new edition : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    const-string v11, "CscParser"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "old csc version : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " new csc version : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    const-string v11, "CscParser"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "old salescode : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " new salescode : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    const-string v11, "CscParser"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "old omc version : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " new omc version : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    invoke-static {v3, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 365
    invoke-static {v4, v8}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 366
    invoke-static {v5, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 367
    invoke-static {v6, v10}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 368
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    goto :goto_0

    .line 370
    :cond_2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 371
    .local v1, "editor":Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 372
    const-string v11, "csc.key.edition"

    invoke-interface {v1, v11, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 373
    const-string v11, "csc.key.version"

    invoke-interface {v1, v11, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 374
    const-string v11, "csc.key.salescode"

    invoke-interface {v1, v11, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 375
    const-string v11, "omc.key.version"

    invoke-interface {v1, v11, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 376
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 378
    const/4 v11, 0x1

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    sput-object v11, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    .line 381
    .end local v1    # "editor":Landroid/content/SharedPreferences$Editor;
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/util/CscParser;->sIsCscChanged:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v1

    .line 337
    .end local v2    # "pref":Landroid/content/SharedPreferences;
    .end local v3    # "oldCscEdition":Ljava/lang/String;
    .end local v4    # "oldCscVersion":Ljava/lang/String;
    .end local v5    # "oldCscSalesCode":Ljava/lang/String;
    .end local v6    # "oldOmcVersion":Ljava/lang/String;
    .end local v7    # "newCscEdition":Ljava/lang/String;
    .end local v8    # "newCscVersion":Ljava/lang/String;
    .end local v9    # "newCscSalesCode":Ljava/lang/String;
    .end local v10    # "newOmcVersion":Ljava/lang/String;
    .end local p0    # "context":Landroid/content/Context;
    .end local p1    # "simslot":I
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static isMultiSimSupported()Z
    .locals 3

    .line 631
    const-string/jumbo v0, "persist.radio.multisim.config"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "dsds"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 632
    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dsda"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 631
    :goto_1
    return v0
.end method

.method public static isPilotSetting(I)Z
    .locals 3
    .param p0, "simslot"    # I

    .line 943
    invoke-static {p0}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSettingVersion(I)Ljava/lang/String;

    move-result-object v0

    .line 944
    .local v0, "version":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 945
    return v2

    .line 947
    :cond_0
    const-string v1, "1.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "PILOT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private static search(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z
    .locals 4
    .param p0, "xpp"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p1, "path"    # Ljava/lang/String;

    .line 844
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 845
    return v1

    .line 848
    :cond_0
    new-instance v0, Ljava/util/StringTokenizer;

    const-string v2, "."

    invoke-direct {v0, p1, v2}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    .local v0, "tokenizer":Ljava/util/StringTokenizer;
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v2

    if-nez v2, :cond_1

    .line 851
    return v1

    .line 855
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    .line 856
    .local v2, "token":Ljava/lang/String;
    invoke-static {p0, v2}, Lcom/sec/internal/ims/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 857
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 859
    :goto_0
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 860
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 861
    invoke-static {p0, v2}, Lcom/sec/internal/ims/util/CscParser;->searchTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 862
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 863
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 865
    :cond_2
    const/4 v1, 0x1

    return v1

    .line 873
    .end local v2    # "token":Ljava/lang/String;
    :catch_0
    move-exception v2

    .line 874
    .local v2, "e":Ljava/io/IOException;
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 871
    .end local v2    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v2

    .line 875
    :cond_3
    nop

    .line 876
    :goto_1
    return v1
.end method

.method private static searchTag(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z
    .locals 3
    .param p0, "xpp"    # Lorg/xmlpull/v1/XmlPullParser;
    .param p1, "name"    # Ljava/lang/String;

    .line 882
    :goto_0
    :try_start_0
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    move v1, v0

    .local v1, "event":I
    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    .line 883
    const/4 v0, 0x2

    if-ne v1, v0, :cond_1

    .line 884
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 885
    return v2

    .line 887
    :cond_0
    invoke-static {p0}, Lcom/sec/internal/ims/util/XmlUtils;->skipCurrentTag(Lorg/xmlpull/v1/XmlPullParser;)V

    goto :goto_0

    .line 890
    :cond_1
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 897
    :cond_2
    goto :goto_1

    .line 895
    .end local v1    # "event":I
    :catch_0
    move-exception v0

    .line 896
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    .line 893
    .end local v0    # "e":Ljava/io/IOException;
    :catch_1
    move-exception v0

    .line 897
    nop

    .line 898
    :goto_1
    const/4 v0, 0x0

    return v0
.end method
