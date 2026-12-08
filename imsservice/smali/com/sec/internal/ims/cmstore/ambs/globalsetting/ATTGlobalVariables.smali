.class public Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;
.super Ljava/lang/Object;
.source "ATTGlobalVariables.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables$ProvisionApiHeaderAttribute;
    }
.end annotation


# static fields
.field public static ACMS_HOST_NAME:Ljava/lang/String; = null

.field public static ACMS_TARGET_URL:Ljava/lang/String; = null

.field public static final AMBS_SENDER_ID:Ljava/lang/String; = "418816648224"

.field public static APPLICATION_ID:Ljava/lang/String; = null

.field public static APP_ID:Ljava/lang/String; = null

.field public static final ATT_DATA_MESSAGE_PORT:Ljava/lang/String; = "5586"

.field public static BUILD_INFO:Ljava/lang/String; = null

.field public static final CONNECT_HTTPS:Ljava/lang/String; = "https://"

.field public static CPS_HOST_NAME:Ljava/lang/String; = null

.field public static DEFAULT_LAB_NC_HOST:Ljava/lang/String; = null

.field public static DEFAULT_NMS_HOST:Ljava/lang/String; = null

.field public static DEFAULT_PRODUCT_NC_HOST:Ljava/lang/String; = null

.field private static HTTP_CLIENT_ID:Ljava/lang/String; = null

.field public static final INIT_SYNC_TERMINAL_FLAG:I = -0x1

.field public static final INTERVAL_ZCODE_API:I = 0xdbba0

.field public static MSG_PROXY_HOST_NAME:Ljava/lang/String; = null

.field public static final MSG_STORE_SERVICE_NAME:Ljava/lang/String; = "msgstoreoemtbs"

.field public static final PHASE_AMBS_SERVICE:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final RESERVED_TIME:I = 0x384

.field public static final SAMSUNG_DEFAULT_NATIVE_MESSAGING_PACKAGE:Ljava/lang/String; = "com.android.mms"

.field private static final TAG:Ljava/lang/String;

.field public static URL_PARAM_STYLE:Ljava/lang/String; = null

.field public static final USER_CTN_LENTH:I = 0xa

.field public static VERSION_NAME:Ljava/lang/String;

.field private static ambsPhaseVersion:I

.field private static mList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 29
    const/4 v0, 0x3

    sput v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ambsPhaseVersion:I

    .line 31
    const-class v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->TAG:Ljava/lang/String;

    .line 33
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->PHASE_AMBS_SERVICE:Ljava/util/HashSet;

    .line 35
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->PHASE_AMBS_SERVICE:Ljava/util/HashSet;

    const-string v1, "3"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 36
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->PHASE_AMBS_SERVICE:Ljava/util/HashSet;

    const-string v1, "4"

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 47
    const-string v0, "SGH_SMC105A"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    .line 51
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 52
    .local v0, "values":[Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SGH_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    .line 55
    .end local v0    # "values":[Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_p4"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->HTTP_CLIENT_ID:Ljava/lang/String;

    .line 57
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "A102U"

    const-string v2, "G889A"

    const-string v3, "N970U"

    const-string v4, "N975U"

    const-string v5, "A505A"

    const-string v6, "N976U"

    const-string v7, "G981U"

    const-string v8, "G986U"

    const-string v9, "G988U"

    const-string v10, "F700U"

    const-string v11, "A015A"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->mList:Ljava/util/ArrayList;

    .line 60
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->mList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 61
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->mList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 62
    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    sput-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->HTTP_CLIENT_ID:Ljava/lang/String;

    .line 63
    goto :goto_1

    .line 60
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 74
    .end local v0    # "i":I
    :cond_1
    :goto_1
    const-string/jumbo v0, "tprodsmsx.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_HOST_NAME:Ljava/lang/String;

    .line 75
    const-string v0, "messagessms.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->MSG_PROXY_HOST_NAME:Ljava/lang/String;

    .line 76
    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->URL_PARAM_STYLE:Ljava/lang/String;

    .line 77
    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->CPS_HOST_NAME:Ljava/lang/String;

    .line 80
    const-string v0, "cns-si.stage.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_LAB_NC_HOST:Ljava/lang/String;

    .line 81
    const-string v0, "cns.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_PRODUCT_NC_HOST:Ljava/lang/String;

    .line 82
    const-string/jumbo v0, "vcnms-c2s.enc.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_NMS_HOST:Ljava/lang/String;

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->MSG_PROXY_HOST_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/GetHUIMSToken?applicationID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_TARGET_URL:Ljava/lang/String;

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mdl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",os=Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",fw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->BUILD_INFO:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getHttpClientID()Ljava/lang/String;
    .locals 1

    .line 163
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->HTTP_CLIENT_ID:Ljava/lang/String;

    return-object v0

    .line 166
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    return-object v0
.end method

.method private static initAppID()V
    .locals 1

    .line 112
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    const-string v0, "ismvAI24FaBhGRJFewoEn2CtsRE="

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APP_ID:Ljava/lang/String;

    goto :goto_0

    .line 115
    :cond_0
    const-string v0, "/8ptGdh1Zj1qutLxu+oBJP1fa4Y="

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APP_ID:Ljava/lang/String;

    .line 117
    :goto_0
    return-void
.end method

.method public static initDefault()V
    .locals 1

    .line 120
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->initAppID()V

    .line 121
    const-string/jumbo v0, "tprodsmsx.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_HOST_NAME:Ljava/lang/String;

    .line 122
    const-string v0, "messagessms.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->MSG_PROXY_HOST_NAME:Ljava/lang/String;

    .line 123
    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->URL_PARAM_STYLE:Ljava/lang/String;

    .line 124
    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->CPS_HOST_NAME:Ljava/lang/String;

    .line 125
    const-string v0, "cns.att.net"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_PRODUCT_NC_HOST:Ljava/lang/String;

    .line 126
    return-void
.end method

.method private static initVersion()V
    .locals 1

    .line 100
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 101
    const-string v0, "5.4.105"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->VERSION_NAME:Ljava/lang/String;

    goto :goto_0

    .line 103
    :cond_0
    const-string v0, "5.3.81"

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->VERSION_NAME:Ljava/lang/String;

    .line 105
    :goto_0
    return-void
.end method

.method public static initVersionName()V
    .locals 3

    .line 108
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init version name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->VERSION_NAME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    return-void
.end method

.method public static isAmbsPhaseIV()Z
    .locals 2

    .line 159
    sget v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ambsPhaseVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isGcmReplacePolling()Z
    .locals 2

    .line 155
    sget v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ambsPhaseVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static setAmbsPhaseVersion(I)V
    .locals 3
    .param p0, "phaseVersion"    # I

    .line 148
    sput p0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ambsPhaseVersion:I

    .line 149
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->initVersion()V

    .line 150
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->initAppID()V

    .line 151
    sget-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ambsPhaseVersion: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ambsPhaseVersion:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    return-void
.end method

.method public static setDebugHttps(Z)V
    .locals 1
    .param p0, "isDebug"    # Z

    .line 143
    invoke-static {}, Lcom/sec/internal/ims/util/httpclient/HttpController;->getInstance()Lcom/sec/internal/ims/util/httpclient/HttpController;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/util/httpclient/HttpController;->setDebugHttps(Z)V

    .line 145
    return-void
.end method

.method public static setValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "appId"    # Ljava/lang/String;
    .param p1, "authHostName"    # Ljava/lang/String;
    .param p2, "cpsHostName"    # Ljava/lang/String;
    .param p3, "ncHostName"    # Ljava/lang/String;

    .line 130
    sput-object p0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APP_ID:Ljava/lang/String;

    .line 131
    sput-object p1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_HOST_NAME:Ljava/lang/String;

    .line 132
    sput-object p2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->MSG_PROXY_HOST_NAME:Ljava/lang/String;

    .line 133
    sput-object p2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->URL_PARAM_STYLE:Ljava/lang/String;

    .line 134
    sput-object p2, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->CPS_HOST_NAME:Ljava/lang/String;

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->MSG_PROXY_HOST_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/GetHUIMSToken?applicationID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->APPLICATION_ID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->ACMS_TARGET_URL:Ljava/lang/String;

    .line 138
    sput-object p3, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->DEFAULT_PRODUCT_NC_HOST:Ljava/lang/String;

    .line 139
    return-void
.end method
