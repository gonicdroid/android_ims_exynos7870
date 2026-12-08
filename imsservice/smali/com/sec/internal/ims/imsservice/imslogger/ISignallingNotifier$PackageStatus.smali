.class public final enum Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;
.super Ljava/lang/Enum;
.source "ISignallingNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PackageStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

.field public static final enum DM_CONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

.field public static final enum DM_DISCONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

.field public static final enum EMERGENCY_MODE:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

.field public static final enum INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

.field public static final enum NOT_INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 13
    new-instance v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    const/4 v1, 0x0

    const-string v2, "NOT_INSTALLED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->NOT_INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    .line 14
    new-instance v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    const/4 v2, 0x1

    const-string v3, "INSTALLED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    .line 15
    new-instance v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    const/4 v3, 0x2

    const-string v4, "DM_CONNECTED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->DM_CONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    .line 16
    new-instance v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    const/4 v4, 0x3

    const-string v5, "DM_DISCONNECTED"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->DM_DISCONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    .line 17
    new-instance v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    const/4 v5, 0x4

    const-string v6, "EMERGENCY_MODE"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->EMERGENCY_MODE:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    .line 12
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    sget-object v6, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->NOT_INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    aput-object v6, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->INSTALLED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->DM_CONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->DM_DISCONNECTED:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->EMERGENCY_MODE:Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    aput-object v1, v0, v5

    sput-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->$VALUES:[Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 12
    const-class v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;
    .locals 1

    .line 12
    sget-object v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->$VALUES:[Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;

    return-object v0
.end method
