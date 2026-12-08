.class public Lcom/sec/internal/ims/imsservice/ImsConstants;
.super Ljava/lang/Object;
.source "ImsConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/ImsConstants$RCS_AS;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$VoiceDomainPrefEutran;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$EmergencyPdnPolicy;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$FtDlParams;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$CmcInfo;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$DeRegistrationCause;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$Packages;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$Intents;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$SecFloatingFeatures;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$SystemPath;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$ServiceType;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$SystemProperties;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$SimMobilityKitTimer;,
        Lcom/sec/internal/ims/imsservice/ImsConstants$Uris;
    }
.end annotation


# static fields
.field public static DOWNLOAD_CONFIG:Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-class v0, Lcom/sec/internal/ims/imsservice/ImsConstants;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants;->LOG_TAG:Ljava/lang/String;

    .line 26
    const-string v0, "downloadconfig"

    sput-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants;->DOWNLOAD_CONFIG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 24
    sget-object v0, Lcom/sec/internal/ims/imsservice/ImsConstants;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method
