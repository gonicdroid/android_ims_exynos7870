.class public final Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;
.super Ljava/lang/Object;
.source "NSDSContractExt.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$CommonColumns;
.implements Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$DeviceColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Devices"
.end annotation


# static fields
.field public static final CONTENT_URI:Landroid/net/Uri;

.field public static final DEVICE_PUSH_TOKEN:Ljava/lang/String; = "device_push_token"

.field public static final OWN_ACTIVATION_STATUS:Ljava/lang/String; = "activation_status"

.field public static final OWN_LOGIN_STATUS:Ljava/lang/String; = "login_status"

.field public static final OWN_NSDS_SERVICE_STATUS:Ljava/lang/String; = "nsds_service_status"

.field public static final OWN_READY_STATUS:Ljava/lang/String; = "ready_status"

.field public static final QUERY_PARAM_DEVICE_NAME:Ljava/lang/String; = "deviceName"

.field public static final QUERY_PARAM_IS_PRIMARY:Ljava/lang/String; = "is_primary"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 788
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;->AUTHORITY_URI:Landroid/net/Uri;

    const-string v1, "devices"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 782
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 783
    return-void
.end method

.method public static final buildDeviceUri(J)Landroid/net/Uri;
    .locals 1
    .param p0, "deviceId"    # J

    .line 831
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p0, p1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static final buildServicesUri(J)Landroid/net/Uri;
    .locals 2
    .param p0, "deviceId"    # J

    .line 848
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p0, p1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    const-string/jumbo v1, "services"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public static final buildUpdateDeviceNameUri(J)Landroid/net/Uri;
    .locals 2
    .param p0, "deviceRowId"    # J

    .line 841
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p0, p1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    const-string/jumbo v1, "update_device_name"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
