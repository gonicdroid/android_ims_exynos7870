.class public final Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$ConnectivityParameterServiceNames;
.super Ljava/lang/Object;
.source "NSDSContractExt.java"

# interfaces
.implements Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$CommonColumns;
.implements Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$ConnectivityServicesColumns;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ConnectivityParameterServiceNames"
.end annotation


# static fields
.field public static final CONTENT_URI:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1308
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt;->AUTHORITY_URI:Landroid/net/Uri;

    const-string v1, "connectivity_service_names"

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$ConnectivityParameterServiceNames;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1302
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1303
    return-void
.end method

.method public static final buildServiceNamesUri(J)Landroid/net/Uri;
    .locals 1
    .param p0, "serviceNameRowId"    # J

    .line 1317
    sget-object v0, Lcom/sec/internal/ims/entitlement/nsds/NSDSContractExt$ConnectivityParameterServiceNames;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p0, p1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method
