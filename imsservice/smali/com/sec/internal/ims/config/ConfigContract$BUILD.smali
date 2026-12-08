.class public Lcom/sec/internal/ims/config/ConfigContract$BUILD;
.super Ljava/lang/Object;
.source "ConfigContract.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigContract;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "BUILD"
.end annotation


# static fields
.field public static final TERMINAL_MODEL:Ljava/lang/String;

.field public static final TERMINAL_OS_VERSION:Ljava/lang/String;

.field public static final TERMINAL_SW_VERSION:Ljava/lang/String;

.field public static final TERMINAL_VENDOR:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_VENDOR:Ljava/lang/String;

    .line 31
    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_OS_VERSION:Ljava/lang/String;

    .line 32
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalModel()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_MODEL:Ljava/lang/String;

    .line 33
    invoke-static {}, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->getTerminalSwVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/ConfigContract$BUILD;->TERMINAL_SW_VERSION:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getTerminalModel()Ljava/lang/String;
    .locals 1

    .line 36
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method public static getTerminalModel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "rcsprofile"    # Ljava/lang/String;

    .line 44
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "CscFeature_IMS_SupportRcsFakeModel"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 45
    const-string v0, "UP_1.0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "UP_2.0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    const-string v0, "SM-G955F"

    return-object v0

    .line 46
    :cond_1
    :goto_0
    const-string v0, "SM-N960F"

    return-object v0

    .line 51
    :cond_2
    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    return-object v0
.end method

.method private static getTerminalSwVersion()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    return-object v0
.end method

.method public static getTerminalSwVersion(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "rcsprofile"    # Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getInstance()Lcom/sec/internal/ims/util/os/ImsCscFeature;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "CscFeature_IMS_SupportRcsFakeModel"

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/util/os/ImsCscFeature;->getBoolean(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 57
    const-string v0, "UP_1.0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "UP_2.0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    const-string v0, "G955FXXE0AAA0"

    return-object v0

    .line 58
    :cond_1
    :goto_0
    const-string v0, "N960FXXE0AAA0"

    return-object v0

    .line 63
    :cond_2
    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    return-object v0
.end method
