.class public Lcom/sec/internal/ims/imsservice/PaniGenerator;
.super Ljava/lang/Object;
.source "PaniGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;
    }
.end annotation


# static fields
.field public static final DEFAULT_IWLAN_PANI_FORMAT:Ljava/lang/String; = "<PREFIX><NODE_ID>"

.field public static final EDGE_PANI_PREFIX:Ljava/lang/String; = "3GPP-GERAN;cgi-3gpp="

.field public static final EHRPD_PANI_PREFIX:Ljava/lang/String; = "3GPP2-1X-HRPD;ci-3gpp2="

.field public static final HEADER_CELL_NET_INFO:Ljava/lang/String; = "Cellular-Network-Info"

.field public static final HEADER_CELL_NET_INFO_CIA:Ljava/lang/String; = "Cellular-Network-Info_With_CIA"

.field public static final HEADER_LAST_PANI:Ljava/lang/String; = "P-Last-Access-Network-Info"

.field public static final HEADER_P_LAST_CELL_ID:Ljava/lang/String; = "P-Last-Cell-ID"

.field public static final IWLAN_PANI_PREFIX:Ljava/lang/String; = "IEEE-802.11"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final LTE_PANI_PREFIX:Ljava/lang/String; = "3GPP-E-UTRAN-FDD;utran-cell-id-3gpp="

.field public static final NR_PANI_PREFIX:Ljava/lang/String; = "3GPP-NR-FDD;utran-cell-id-3gpp="

.field private static final PLANIINTIME_PREF:Ljava/lang/String; = "PLANIINTIME"

.field private static final PLANI_PREF:Ljava/lang/String; = "PLANI"

.field public static final TDLTE_PANI_PREFIX:Ljava/lang/String; = "3GPP-E-UTRAN-TDD;utran-cell-id-3gpp="

.field public static final UMTS_PANI_PREFIX:Ljava/lang/String; = "3GPP-UTRAN-FDD;utran-cell-id-3gpp="


# instance fields
.field private isSoftPhone:Z

.field private mContext:Landroid/content/Context;

.field private mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

.field private mLastPanis:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

.field private mPrevPlanis:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/sec/internal/ims/imsservice/PaniGenerator;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/PdnController;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    .line 76
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mLastPanis:Ljava/util/List;

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPrevPlanis:Ljava/util/List;

    .line 81
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isSoftPhone:Z

    .line 84
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    .line 85
    iput-object p2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 86
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 88
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSoftphoneEnabled()Z

    move-result v1

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isSoftPhone:Z

    .line 90
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 91
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPrevPlanis:Ljava/util/List;

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    const-string v4, "imsconfig"

    const-string v5, "PLANI"

    invoke-static {v1, v3, v4, v5, v0}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 93
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mLastPanis:Ljava/util/List;

    const-string v3, ""

    invoke-interface {v2, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 90
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    .end local v1    # "i":I
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;-><init>(Lcom/sec/internal/ims/imsservice/PaniGenerator;Lcom/sec/internal/ims/imsservice/PaniGenerator$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    .line 97
    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Lcom/sec/internal/ims/imsservice/PdnController;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;
    .param p1, "x1"    # I

    .line 49
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getTac(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/imsservice/PaniGenerator;I)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;
    .param p1, "x1"    # I

    .line 49
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getLac(I)I

    move-result v0

    return v0
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 49
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isSoftPhone:Z

    return v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/imsservice/PaniGenerator;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/PaniGenerator;

    .line 49
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getWifiBssid()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getLac(I)I
    .locals 7
    .param p1, "phoneId"    # I

    .line 510
    const/4 v0, 0x0

    .line 511
    .local v0, "lac":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getCellLocation(IZ)Landroid/telephony/CellLocation;

    move-result-object v1

    .line 512
    .local v1, "cellLocation":Landroid/telephony/CellLocation;
    instance-of v3, v1, Landroid/telephony/gsm/GsmCellLocation;

    if-eqz v3, :cond_1

    .line 513
    move-object v2, v1

    check-cast v2, Landroid/telephony/gsm/GsmCellLocation;

    .line 514
    .local v2, "location":Landroid/telephony/gsm/GsmCellLocation;
    invoke-virtual {v2}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v0

    .line 515
    .end local v2    # "location":Landroid/telephony/gsm/GsmCellLocation;
    :cond_0
    goto :goto_1

    :cond_1
    instance-of v3, v1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v3, :cond_0

    .line 516
    move-object v3, v1

    check-cast v3, Landroid/telephony/cdma/CdmaCellLocation;

    .line 518
    .local v3, "location":Landroid/telephony/cdma/CdmaCellLocation;
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getLteTac"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1

    .line 520
    .local v4, "getLTETac":Ljava/lang/reflect/Method;
    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    move v0, v2

    .line 524
    goto :goto_0

    .line 521
    :catch_0
    move-exception v2

    .line 523
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1

    .line 527
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "getLTETac":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 525
    :catch_1
    move-exception v2

    .line 526
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 529
    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    .end local v3    # "location":Landroid/telephony/cdma/CdmaCellLocation;
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLac:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 530
    return v0
.end method

.method private getPrevioutPlani(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 778
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPrevPlanis:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 779
    .local v0, "prevPlani":Ljava/lang/String;
    return-object v0

    .line 780
    .end local v0    # "prevPlani":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 781
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v1, ""

    return-object v1
.end method

.method private getStoredLastPani(I)Ljava/lang/String;
    .locals 2
    .param p1, "phoneId"    # I

    .line 787
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mLastPanis:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 788
    .local v0, "lastPani":Ljava/lang/String;
    return-object v0

    .line 789
    .end local v0    # "lastPani":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 790
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    const-string v1, ""

    return-object v1
.end method

.method private getTac(I)I
    .locals 7
    .param p1, "phoneId"    # I

    .line 567
    const/4 v0, 0x0

    .line 568
    .local v0, "tac":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getCellLocation(IZ)Landroid/telephony/CellLocation;

    move-result-object v1

    .line 569
    .local v1, "cellLocation":Landroid/telephony/CellLocation;
    instance-of v3, v1, Landroid/telephony/gsm/GsmCellLocation;

    if-eqz v3, :cond_0

    .line 571
    move-object v2, v1

    check-cast v2, Landroid/telephony/gsm/GsmCellLocation;

    invoke-virtual {v2}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v0

    goto :goto_1

    .line 572
    :cond_0
    instance-of v3, v1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v3, :cond_1

    .line 573
    move-object v3, v1

    check-cast v3, Landroid/telephony/cdma/CdmaCellLocation;

    .line 575
    .local v3, "location":Landroid/telephony/cdma/CdmaCellLocation;
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getLteTac"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1

    .line 577
    .local v4, "getLTETac":Ljava/lang/reflect/Method;
    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 578
    .local v2, "retVal":Ljava/lang/Integer;
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    move v0, v5

    .line 582
    .end local v2    # "retVal":Ljava/lang/Integer;
    goto :goto_0

    .line 579
    :catch_0
    move-exception v2

    .line 581
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1

    .line 585
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "getLTETac":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 583
    :catch_1
    move-exception v2

    .line 584
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 587
    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    .end local v3    # "location":Landroid/telephony/cdma/CdmaCellLocation;
    :cond_1
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLTETac:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 588
    return v0
.end method

.method private getWifiBssid()Ljava/lang/String;
    .locals 6

    .line 746
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 747
    const-string/jumbo v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 749
    .local v0, "wifiManager":Landroid/net/wifi/WifiManager;
    const/4 v1, 0x0

    .line 750
    .local v1, "bssid":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 751
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    .line 752
    .local v2, "wifiInfo":Landroid/net/wifi/WifiInfo;
    if-eqz v2, :cond_0

    .line 753
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    .line 754
    sget-object v3, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "WifiManager.getBSSID(): ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    .end local v2    # "wifiInfo":Landroid/net/wifi/WifiInfo;
    :cond_0
    return-object v1
.end method

.method private setPrevioutPlani(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "pani"    # Ljava/lang/String;

    .line 796
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPrevPlanis:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 799
    goto :goto_0

    .line 797
    :catch_0
    move-exception v0

    .line 798
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "setPrevioutPlani: IndexOutOfBoundsException"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 800
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_0
    return-void
.end method

.method private storeLastPani(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "pani"    # Ljava/lang/String;

    .line 804
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mLastPanis:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .line 807
    goto :goto_0

    .line 805
    :catch_0
    move-exception v0

    .line 806
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "storeLastPani: IndexOutOfBoundsException"

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 808
    .end local v0    # "e":Ljava/lang/IndexOutOfBoundsException;
    :goto_0
    return-void
.end method


# virtual methods
.method protected bytesToHexString([B)Ljava/lang/String;
    .locals 5
    .param p1, "bytes"    # [B

    .line 762
    if-nez p1, :cond_0

    .line 763
    const/4 v0, 0x0

    return-object v0

    .line 765
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p1

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 766
    .local v0, "ret":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 768
    aget-byte v2, p1, v1

    shr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 769
    .local v2, "b":I
    const-string v3, "0123456789abcdef"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 770
    aget-byte v4, p1, v1

    and-int/lit8 v2, v4, 0xf

    .line 771
    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 766
    .end local v2    # "b":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 773
    .end local v1    # "i":I
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public generate(ILjava/lang/String;I)Ljava/lang/String;
    .locals 4
    .param p1, "pdn"    # I
    .param p2, "fallbackPlmn"    # Ljava/lang/String;
    .param p3, "phoneId"    # I

    .line 100
    invoke-static {p3}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 101
    .local v0, "subId":I
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "generate: subId - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 102
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataNetworkType(I)I

    move-result v1

    .line 109
    .local v1, "network":I
    const/16 v2, 0x12

    const/16 v3, 0xf

    if-ne p1, v3, :cond_1

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isSoftPhone:Z

    if-nez v3, :cond_1

    .line 110
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEmergencyEpdgConnected(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 111
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    invoke-virtual {v3, v2, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generate(II)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 113
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    const/16 v3, 0xd

    invoke-virtual {v2, v3, p2, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 116
    :cond_1
    const/4 v3, 0x1

    if-eq p1, v3, :cond_3

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 117
    invoke-virtual {v3, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/imsservice/PdnController;->isWifiConnected()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 119
    :cond_2
    if-ne v1, v2, :cond_4

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    .line 120
    invoke-virtual {v2, p3}, Lcom/sec/internal/ims/imsservice/PdnController;->isEpdgConnected(I)Z

    move-result v2

    if-nez v2, :cond_4

    .line 121
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2, v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getVoiceNetworkType(I)I

    move-result v1

    goto :goto_1

    .line 118
    :cond_3
    :goto_0
    const/16 v1, 0x12

    .line 124
    :cond_4
    :goto_1
    if-nez v1, :cond_5

    .line 125
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string v3, "network is unkown."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    const/4 v2, 0x0

    return-object v2

    .line 129
    :cond_5
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    invoke-virtual {v2, v1, p2, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generate(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method protected getCid(I)I
    .locals 7
    .param p1, "phoneId"    # I

    .line 534
    const/4 v0, 0x0

    .line 535
    .local v0, "cid":I
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mPdnController:Lcom/sec/internal/ims/imsservice/PdnController;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/imsservice/PdnController;->getCellLocation(IZ)Landroid/telephony/CellLocation;

    move-result-object v1

    .line 536
    .local v1, "cellLocation":Landroid/telephony/CellLocation;
    instance-of v3, v1, Landroid/telephony/gsm/GsmCellLocation;

    if-eqz v3, :cond_1

    .line 537
    move-object v2, v1

    check-cast v2, Landroid/telephony/gsm/GsmCellLocation;

    .line 538
    .local v2, "location":Landroid/telephony/gsm/GsmCellLocation;
    invoke-virtual {v2}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result v0

    .line 539
    .end local v2    # "location":Landroid/telephony/gsm/GsmCellLocation;
    :cond_0
    goto :goto_1

    :cond_1
    instance-of v3, v1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v3, :cond_0

    .line 540
    move-object v3, v1

    check-cast v3, Landroid/telephony/cdma/CdmaCellLocation;

    .line 542
    .local v3, "location":Landroid/telephony/cdma/CdmaCellLocation;
    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getLteCellId"

    new-array v6, v2, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_1

    .line 544
    .local v4, "getLteCellId":Ljava/lang/reflect/Method;
    :try_start_1
    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    move v0, v2

    .line 548
    goto :goto_0

    .line 545
    :catch_0
    move-exception v2

    .line 547
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1

    .line 551
    .end local v2    # "e":Ljava/lang/Exception;
    .end local v4    # "getLteCellId":Ljava/lang/reflect/Method;
    :goto_0
    goto :goto_1

    .line 549
    :catch_1
    move-exception v2

    .line 550
    .local v2, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v2}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 553
    .end local v2    # "e":Ljava/lang/NoSuchMethodException;
    .end local v3    # "location":Landroid/telephony/cdma/CdmaCellLocation;
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCid:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 554
    return v0
.end method

.method public getLastPani(ILcom/sec/ims/settings/ImsProfile;Ljava/util/Date;)Ljava/lang/String;
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p3, "currentTime"    # Ljava/util/Date;

    .line 668
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getStoredLastPani(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 669
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "imsconfig"

    const-string v3, "PLANI"

    invoke-static {p1, v0, v2, v3, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getString(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 671
    .local v0, "sp":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 672
    return-object v0

    .line 674
    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->storeLastPani(ILjava/lang/String;)V

    .line 677
    .end local v0    # "sp":Ljava/lang/String;
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getStoredLastPani(I)Ljava/lang/String;

    move-result-object v0

    .line 678
    .local v0, "plani":Ljava/lang/String;
    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->needTimeStampForLastPani(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v1

    .line 685
    .local v1, "needTimeStamp":Z
    invoke-virtual {p2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v3, :cond_2

    .line 686
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    .line 687
    .local v2, "subId":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getVoiceNetworkType(I)I

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 689
    invoke-interface {v3, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceStateForSubscriber(I)I

    move-result v3

    if-nez v3, :cond_2

    .line 691
    const-string v3, ";\"\\d{4}-\\d{2}-\\d{2}T\\d{2}:\\d{2}:\\d{2}.*$"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 692
    const/4 v1, 0x0

    .line 696
    .end local v2    # "subId":I
    :cond_2
    if-eqz v1, :cond_5

    .line 698
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    .line 699
    .local v2, "pattern":Ljava/lang/String;
    invoke-virtual {p2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 700
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_3

    .line 701
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    goto :goto_0

    .line 702
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_4

    .line 703
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ssZZZZZ"

    .line 705
    :cond_4
    :goto_0
    new-instance v4, Ljava/text/SimpleDateFormat;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v2, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 706
    .local v4, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ";\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 709
    .end local v2    # "pattern":Ljava/lang/String;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v4    # "sdf":Ljava/text/SimpleDateFormat;
    :cond_5
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getLastPani: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 710
    return-object v0
.end method

.method public getTimeInPlani(I)J
    .locals 6
    .param p1, "phoneId"    # I

    .line 493
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "user_config"

    const-string v3, "PLANIINTIME"

    const-wide/16 v4, 0x0

    move v0, p1

    invoke-static/range {v0 .. v5}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getLong(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    .line 495
    .local v0, "time":J
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getTimeInPlani: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 496
    return-wide v0
.end method

.method public isChangedPlani(ILjava/lang/String;)Z
    .locals 4
    .param p1, "phoneId"    # I
    .param p2, "plani"    # Ljava/lang/String;

    .line 469
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getPrevioutPlani(I)Ljava/lang/String;

    move-result-object v0

    .line 470
    .local v0, "prevPlani":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isChangedPlani: prev plani "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", curr plani "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 472
    invoke-static {v0, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 473
    const/4 v1, 0x0

    return v1

    .line 475
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->setPrevioutPlani(ILjava/lang/String;)V

    .line 476
    const/4 v1, 0x1

    return v1
.end method

.method protected isValidPani(Ljava/lang/String;I)Z
    .locals 7
    .param p1, "pani"    # Ljava/lang/String;
    .param p2, "phoneId"    # I

    .line 714
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 715
    return v1

    .line 723
    :cond_0
    invoke-static {p2}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v0

    .line 724
    .local v0, "subId":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v2, v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getDataNetworkType(I)I

    move-result v2

    .line 725
    .local v2, "network":I
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v3, v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getServiceStateForSubscriber(I)I

    move-result v3

    .line 727
    .local v3, "voiceSvcState":I
    sget-object v4, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isValidPani: PANI ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "] network ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "] voiceSvcState ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 730
    const-string v4, "IEEE-802.11"

    invoke-virtual {p1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 734
    const/16 v4, 0x12

    if-ne v2, v4, :cond_1

    if-nez v3, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1

    .line 737
    :cond_3
    if-eqz v3, :cond_4

    .line 738
    return v1

    .line 741
    :cond_4
    const-string v1, "i-wlan-node-id="

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method

.method public needCellInfoAge(Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 2
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 500
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getLastPaniHeader()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cellular-Network-Info_With_CIA"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public needTimeStampForLastPani(Lcom/sec/ims/settings/ImsProfile;)Z
    .locals 2
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;

    .line 505
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getLastPaniHeader()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Cellular-Network-Info_With_CIA"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 506
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->BOG:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 505
    :goto_0
    return v0
.end method

.method protected queryCellInfoForQualcomm()V
    .locals 3

    .line 558
    sget-object v0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryCellInfoForQualcomm"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v0

    .line 561
    .local v0, "cellInfoValue":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    if-nez v0, :cond_0

    .line 562
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string v2, "cellInfo is null."

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    :cond_0
    return-void
.end method

.method public removePreviousPlani(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 481
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getPrevioutPlani(I)Ljava/lang/String;

    move-result-object v0

    .line 482
    .local v0, "prevPlani":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removePreviousPlani: prev plani "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 483
    const-string v1, ""

    invoke-direct {p0, p1, v1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->setPrevioutPlani(ILjava/lang/String;)V

    .line 484
    return-void
.end method

.method public setLkcForLastPani(ILjava/lang/String;Lcom/sec/ims/settings/ImsProfile;Ljava/util/Date;)V
    .locals 7
    .param p1, "phoneId"    # I
    .param p2, "pani"    # Ljava/lang/String;
    .param p3, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p4, "currentTime"    # Ljava/util/Date;

    .line 610
    invoke-virtual {p3}, Lcom/sec/ims/settings/ImsProfile;->getLastPaniHeader()Ljava/lang/String;

    move-result-object v0

    .line 611
    .local v0, "lastPaniHeader":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 612
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setLkcForLastPani: No Last PANI header for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    return-void

    .line 616
    :cond_0
    invoke-virtual {p0, p2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isValidPani(Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_1

    .line 617
    sget-object v1, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "setLkcForLastPani: current PANI is not valid!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    return-void

    .line 622
    :cond_1
    const-string v1, "IEEE-802.11"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 623
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->storeLastPani(ILjava/lang/String;)V

    goto :goto_0

    .line 625
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSubId(I)I

    move-result v2

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getVoiceNetworkType(I)I

    move-result v1

    .line 626
    .local v1, "voiceRatType":I
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mGenerator:Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;

    invoke-virtual {v2, v1, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator$PaniGeneratorBase;->generate(II)Ljava/lang/String;

    move-result-object v2

    .line 628
    .local v2, "underlyingCellularPani":Ljava/lang/String;
    invoke-virtual {p0, v2, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->isValidPani(Ljava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_3

    .line 629
    sget-object v3, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "setLkcForLastPani: underlyingCellularPani is not valid!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    return-void

    .line 632
    :cond_3
    invoke-direct {p0, p1, v2}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->storeLastPani(ILjava/lang/String;)V

    .line 635
    .end local v1    # "voiceRatType":I
    .end local v2    # "underlyingCellularPani":Ljava/lang/String;
    :goto_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getStoredLastPani(I)Ljava/lang/String;

    move-result-object v1

    .line 637
    .local v1, "storedPani":Ljava/lang/String;
    invoke-virtual {p0, p3}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->needTimeStampForLastPani(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 638
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ssZ"

    .line 639
    .local v2, "pattern":Ljava/lang/String;
    invoke-virtual {p3}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    .line 640
    .local v3, "mno":Lcom/sec/internal/ims/util/Mno;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->TMOUS:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_4

    .line 641
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ss.SSSXXX"

    goto :goto_1

    .line 642
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->CELLC_SOUTHAFRICA:Lcom/sec/internal/ims/util/Mno;

    if-ne v3, v4, :cond_5

    .line 643
    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ssZZZZZ"

    .line 645
    :cond_5
    :goto_1
    new-instance v4, Ljava/text/SimpleDateFormat;

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v4, v2, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 646
    .local v4, "sdf":Ljava/text/SimpleDateFormat;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ";\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1, v5}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->storeLastPani(ILjava/lang/String;)V

    .line 650
    .end local v2    # "pattern":Ljava/lang/String;
    .end local v3    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v4    # "sdf":Ljava/text/SimpleDateFormat;
    :cond_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/imsservice/PaniGenerator;->getStoredLastPani(I)Ljava/lang/String;

    move-result-object v1

    .line 651
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    const-string v3, "imsconfig"

    const-string v4, "PLANI"

    invoke-static {p1, v2, v3, v4, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    sget-object v2, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "setLkcForLastPani: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 654
    return-void
.end method

.method public setTimeInPlani(IJ)V
    .locals 6
    .param p1, "phoneId"    # I
    .param p2, "time"    # J

    .line 487
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "user_config"

    const-string v3, "PLANIINTIME"

    move v0, p1

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    .line 489
    sget-object v0, Lcom/sec/internal/ims/imsservice/PaniGenerator;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setTimeInPlani: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 490
    return-void
.end method
