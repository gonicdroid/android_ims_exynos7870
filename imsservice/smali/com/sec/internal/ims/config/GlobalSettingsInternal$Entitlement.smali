.class public Lcom/sec/internal/ims/config/GlobalSettingsInternal$Entitlement;
.super Ljava/lang/Object;
.source "GlobalSettingsInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/GlobalSettingsInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entitlement"
.end annotation


# static fields
.field public static final DEVICE_GROUP:Ljava/lang/String; = "device_group"

.field public static final SUPPORT_CONFIGSERVER:Ljava/lang/String; = "support_configserver"

.field public static final WFC_AUTO_ON:Ljava/lang/String; = "wfc_auto_on"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
