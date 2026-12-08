.class public Lcom/sec/internal/ims/imsservice/ImsConstants$SystemProperties;
.super Ljava/lang/Object;
.source "ImsConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/ImsConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SystemProperties"
.end annotation


# static fields
.field public static final CURRENT_PLMN:Ljava/lang/String; = "ril.currentplmn"

.field public static final FIRST_API_VERSION:Ljava/lang/String; = "ro.product.first_api_level"

.field public static final GCF_MODE_PROPERTY:Ljava/lang/String; = "persist.ims.gcfmode"

.field public static final GCF_MODE_PROPERTY_P_OS:Ljava/lang/String; = "persist.radio.gcfmode"

.field public static final IMS_TEST_MODE_PROP:Ljava/lang/String; = "persist.sys.ims_test_mode"

.field public static final PLMN_DOMESTIC:Ljava/lang/String; = "domestic"

.field public static final PS_INDICATOR:Ljava/lang/String; = "ril.ims.ltevoicesupport"

.field public static final SIMMOBILITY_ENABLE:Ljava/lang/String; = "persist.ims.simmobility"

.field public static final SIM_STATE:Ljava/lang/String; = "gsm.sim.state"

.field public static final SYSTEM_AS_ROOT:Ljava/lang/String; = "ro.build.system_root_image"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
