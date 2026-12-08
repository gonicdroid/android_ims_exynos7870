.class public interface abstract Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier;
.super Ljava/lang/Object;
.source "ISignallingNotifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier$PackageStatus;
    }
.end annotation


# static fields
.field public static final ACTION_SIP_MESSAGE:Ljava/lang/String; = "com.sec.imsservice.sip.signalling"

.field public static final DEBUG:Z

.field public static final PERMISSION:Ljava/lang/String; = "com.sec.imsservice.sip.signalling.READ_PERMISSION"

.field public static final SHIPBUILD:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 7
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "eng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier;->DEBUG:Z

    .line 8
    const-string/jumbo v0, "ro.product_ship"

    const-string v1, "false"

    invoke-static {v0, v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/sec/internal/ims/imsservice/imslogger/ISignallingNotifier;->SHIPBUILD:Z

    return-void
.end method


# virtual methods
.method public abstract send(Ljava/lang/Object;)Z
.end method
