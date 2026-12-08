.class public final Lcom/sec/internal/ims/scab/CABNamespaces$CABSettings;
.super Ljava/lang/Object;
.source "CABNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/scab/CABNamespaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CABSettings"
.end annotation


# static fields
.field public static final ADDRESS_BOOK_RESOURCE_URL:Ljava/lang/String; = "/phone20/AB_Management/v1/addressBook/"

.field public static final LINE_BAN_RESOURCE_URL:Ljava/lang/String; = "/phone20/lineManagement/v1/lines/ban/"

.field public static final LINE_MANAGEMENT_RESOURCE_URL:Ljava/lang/String; = "/phone20/lineManagement/v1/lines/"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
