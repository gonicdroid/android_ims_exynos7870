.class public Lcom/sec/internal/ims/util/os/Debug;
.super Ljava/lang/Object;
.source "Debug.java"


# static fields
.field public static final DEBUG_LEVEL_HIGH:I = 0x3

.field public static final DEBUG_LEVEL_LOW:I = 0x1

.field public static final DEBUG_LEVEL_MID:I = 0x2

.field private static final DEBUG_LEVEL_PROP:Ljava/lang/String; = "ro.boot.debug_level"

.field private static final DEBUG_LEVEL_PROP_HIGH:Ljava/lang/String; = "0x4948"

.field private static final DEBUG_LEVEL_PROP_LOW:Ljava/lang/String; = "0x4f4c"

.field private static final DEBUG_LEVEL_PROP_MID:Ljava/lang/String; = "0x494d"

.field private static final DEBUG_LEVEL_SILENT_LOG:Ljava/lang/String; = "dev.silentlog.on"

.field private static final PRODUCT_SHIP_PROP:Ljava/lang/String; = "ro.product_ship"

.field private static mSilentLogEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const/4 v0, 0x0

    sput-boolean v0, Lcom/sec/internal/ims/util/os/Debug;->mSilentLogEnabled:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSystemDebugLevel()I
    .locals 3

    .line 45
    const/4 v0, 0x2

    .line 46
    .local v0, "level":I
    const-string v1, "0x4f4c"

    const-string/jumbo v2, "ro.boot.debug_level"

    invoke-static {v2, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 48
    .local v2, "sysDebuglevel":Ljava/lang/String;
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/sec/internal/ims/util/os/Debug;->mSilentLogEnabled:Z

    if-nez v1, :cond_0

    .line 51
    const/4 v0, 0x1

    goto :goto_0

    .line 52
    :cond_0
    const-string v1, "0x494d"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 53
    const/4 v0, 0x2

    goto :goto_0

    .line 54
    :cond_1
    const-string v1, "0x4948"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 55
    const/4 v0, 0x3

    .line 57
    :cond_2
    :goto_0
    return v0
.end method

.method public static isProductShip()I
    .locals 3

    .line 36
    invoke-static {}, Landroid/os/Debug;->isProductShip()I

    move-result v0

    .line 37
    .local v0, "response":I
    if-nez v0, :cond_0

    .line 38
    const-string/jumbo v1, "true"

    const-string/jumbo v2, "ro.product_ship"

    invoke-static {v2, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    move v0, v1

    .line 41
    :cond_0
    return v0
.end method

.method public static setSilentLogEnabled(Z)V
    .locals 2
    .param p0, "onoff"    # Z

    .line 61
    const-string v0, "dev.silentlog.on"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "On"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/util/os/Debug;->mSilentLogEnabled:Z

    .line 62
    return-void
.end method
