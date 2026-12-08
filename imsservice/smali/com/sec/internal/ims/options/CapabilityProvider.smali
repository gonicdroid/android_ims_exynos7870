.class public Lcom/sec/internal/ims/options/CapabilityProvider;
.super Landroid/content/ContentProvider;
.source "CapabilityProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;,
        Lcom/sec/internal/ims/options/CapabilityProvider$Projections;
    }
.end annotation


# static fields
.field public static final ADDITIONAL_INFO_LOCAL_OFFLINE:Ljava/lang/String; = "local_offline;"

.field public static final ADDITIONAL_INFO_NONE:Ljava/lang/String; = ""

.field public static final ADDITIONAL_INFO_REMOTE_OFFLINE:Ljava/lang/String; = "remote_offline;"

.field public static final ADDITIONAL_INFO_REMOTE_ONLINE:Ljava/lang/String; = "fresh;"

.field public static final AUTHORITY:Ljava/lang/String; = "com.samsung.rcs.serviceprovider"

.field private static final LOG_TAG:Ljava/lang/String; = "CapabilityProvider"

.field private static final N_INCALL_SERVICE:I = 0x4

.field private static final N_LOOKUP_URI:I = 0x1

.field private static final N_LOOKUP_URI_ID:I = 0x2

.field private static final N_OPERATOR_RCS_VERSION:I = 0x7

.field private static final N_OWN_CAPS:I = 0x5

.field private static final N_RCS_BIG_DATA:I = 0x8

.field private static final N_RCS_ENABLED_STATIC:I = 0x6

.field private static final N_SIP_URI:I = 0x3

.field private static final OPTIONS_PATTERN:Ljava/util/regex/Pattern;

.field public static ready_ish:Z

.field public static ready_vsh:Z


# instance fields
.field private mAsyncResults:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/ims/options/Capabilities;",
            ">;"
        }
    .end annotation
.end field

.field private mCapDiscModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mContext:Landroid/content/Context;

.field private mDataNetworkType:I

.field private mIsWifiConnected:Z

.field private mLastInCallUri:Lcom/sec/ims/util/ImsUri;

.field private final mLock:Ljava/lang/Object;

.field private mMatcher:Landroid/content/UriMatcher;

.field private final mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

.field private mReceiver:Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;

.field private mService:Lcom/sec/ims/options/ICapabilityService;

.field private final mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 72
    const-string v0, "\\?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/options/CapabilityProvider;->OPTIONS_PATTERN:Ljava/util/regex/Pattern;

    .line 108
    const/4 v0, 0x1

    sput-boolean v0, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_ish:Z

    .line 109
    sput-boolean v0, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 69
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 75
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    .line 76
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    .line 77
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mCapDiscModule:Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 80
    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLastInCallUri:Lcom/sec/ims/util/ImsUri;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLock:Ljava/lang/Object;

    .line 86
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mDataNetworkType:I

    .line 87
    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mIsWifiConnected:Z

    .line 1079
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityProvider$2;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/options/CapabilityProvider$2;-><init>(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 1095
    new-instance v0, Lcom/sec/internal/ims/options/CapabilityProvider$3;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/options/CapabilityProvider$3;-><init>(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/options/CapabilityProvider;)Lcom/sec/ims/options/ICapabilityService;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    return-object v0
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/options/CapabilityProvider;Lcom/sec/ims/options/ICapabilityService;)Lcom/sec/ims/options/ICapabilityService;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;
    .param p1, "x1"    # Lcom/sec/ims/options/ICapabilityService;

    .line 69
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    return-object p1
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/options/CapabilityProvider;)Lcom/sec/ims/util/ImsUri;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLastInCallUri:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/options/CapabilityProvider;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mIsWifiConnected:Z

    return v0
.end method

.method static synthetic access$1002(Lcom/sec/internal/ims/options/CapabilityProvider;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;
    .param p1, "x1"    # Z

    .line 69
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mIsWifiConnected:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/options/CapabilityProvider;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->notifyInCallServicesChange()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/options/CapabilityProvider;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/options/CapabilityProvider;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->wakeup()V

    return-void
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/options/CapabilityProvider;Lcom/sec/ims/util/ImsUri;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;
    .param p1, "x1"    # Lcom/sec/ims/util/ImsUri;

    .line 69
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityProvider;->notifyCapabilityChange(Lcom/sec/ims/util/ImsUri;)V

    return-void
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/options/CapabilityProvider;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    invoke-direct {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->notifyOwnServicesChange()V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/options/CapabilityProvider;)Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mReceiver:Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/options/CapabilityProvider;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;

    .line 69
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/options/CapabilityProvider;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/CapabilityProvider;
    .param p1, "x1"    # I

    .line 69
    iput p1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mDataNetworkType:I

    return p1
.end method

.method private createFtHttpRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 849
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 850
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_FT_HTTP:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 852
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.filetransfer.action.FILE_TRANSFER"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 849
    return-object v0
.end method

.method private createFtRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 837
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 838
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_FT:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 840
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.filetransfer.action.FILE_TRANSFER"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 837
    return-object v0
.end method

.method private createImRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 826
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 827
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_CHAT:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 828
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.instantmessaging.VIEW_CHAT"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 826
    return-object v0
.end method

.method public static createIntentFilter()Landroid/content/IntentFilter;
    .locals 2

    .line 1202
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1204
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.sec.rcs.mediatransfer.ish.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 1205
    const-string v1, "com.sec.rcs.mediatransfer.ish.notification.CSH_SERVICE_NOT_READY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1206
    const-string v1, "com.sec.rcs.mediatransfer.vsh.category.NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    .line 1207
    const-string v1, "com.sec.rcs.mediatransfer.vsh.notification.CSH_SERVICE_NOT_READY"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1209
    return-object v0
.end method

.method private createPublicMsgRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 941
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 942
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_PUBLIC_MSG:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 944
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.instantmessaging.VIEW_CHAT"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 941
    return-object v0
.end method

.method private createSlmRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 891
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 892
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_STANDALONE_MSG:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 893
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.instantmessaging.VIEW_CHAT"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 891
    return-object v0
.end method

.method private createStickerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 930
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 931
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_STICKER:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 933
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.instantmessaging.VIEW_CHAT"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 930
    return-object v0
.end method

.method private getAsyncCapexResult(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;
    .locals 2
    .param p1, "identity"    # Lcom/sec/ims/util/ImsUri;

    .line 259
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/ims/options/Capabilities;

    .line 260
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    if-eqz v0, :cond_0

    .line 261
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_0
    return-object v0
.end method

.method private getImsUriListFromQuery(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 8
    .param p1, "urisToQuery"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 758
    const-string v0, "CapabilityProvider"

    if-nez p1, :cond_0

    .line 759
    const-string v1, "getImsUriListFromQuery: null uris"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    const/4 v0, 0x0

    return-object v0

    .line 762
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 763
    .local v1, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    const-string v2, "\\s*,\\s*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 764
    .local v2, "uriStringList":[Ljava/lang/String;
    if-eqz v2, :cond_3

    .line 765
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 766
    .local v5, "uriString":Ljava/lang/String;
    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 767
    .local v6, "sipUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    goto :goto_1

    .line 771
    :cond_1
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 768
    :cond_2
    :goto_1
    const-string v7, "getImsUriListFromQuery: Invalid uri."

    invoke-static {v0, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    nop

    .line 765
    .end local v5    # "uriString":Ljava/lang/String;
    .end local v6    # "sipUri":Lcom/sec/ims/util/ImsUri;
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 774
    :cond_3
    return-object v1
.end method

.method private getRequeryStrategyId(Ljava/lang/String;)Lcom/sec/ims/options/CapabilityRefreshType;
    .locals 1
    .param p1, "extraString"    # Ljava/lang/String;

    .line 789
    const-string v0, "disable_requery"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 794
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0

    .line 795
    :cond_0
    const-string v0, "force_requery"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 800
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0

    .line 801
    :cond_1
    const-string v0, "force_requery_uce"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 805
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_UCE:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0

    .line 806
    :cond_2
    const-string v0, "force_requery_sync"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 810
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->FORCE_REFRESH_SYNC:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0

    .line 811
    :cond_3
    const-string v0, "msg_conditional_requery"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 817
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH_IN_MSG_CTX:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0

    .line 820
    :cond_4
    sget-object v0, Lcom/sec/ims/options/CapabilityRefreshType;->ONLY_IF_NOT_FRESH:Lcom/sec/ims/options/CapabilityRefreshType;

    return-object v0
.end method

.method private notifyCapabilityChange(Lcom/sec/ims/util/ImsUri;)V
    .locals 4
    .param p1, "updated"    # Lcom/sec/ims/util/ImsUri;

    .line 1114
    const-string v0, "CapabilityProvider"

    const-string v1, "notifyCapabilityChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1116
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1118
    .local v1, "cr":Landroid/content/ContentResolver;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyCapabilityChange: uri "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://com.samsung.rcs.serviceprovider/sip/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1121
    .local v0, "uri":Landroid/net/Uri;
    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1122
    return-void
.end method

.method private notifyInCallServicesChange()V
    .locals 3

    .line 1154
    const-string v0, "CapabilityProvider"

    const-string v1, "notifyInCallServicesChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1158
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    const-string v1, "content://com.samsung.rcs.serviceprovider/incall"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1159
    return-void
.end method

.method private notifyOwnServicesChange()V
    .locals 3

    .line 1137
    const-string v0, "CapabilityProvider"

    const-string v1, "notifyOwnServicesChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1139
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1141
    .local v0, "contentResolver":Landroid/content/ContentResolver;
    const-string v1, "content://com.samsung.rcs.serviceprovider/own"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1142
    return-void
.end method

.method private waitForUpdate(Lcom/sec/ims/util/ImsUri;)V
    .locals 4
    .param p1, "remote"    # Lcom/sec/ims/util/ImsUri;

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "waitForUpdate: remote uri "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 243
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLock:Ljava/lang/Object;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v1, v2, v3}, Ljava/lang/Object;->wait(J)V

    .line 244
    monitor-exit v0

    .line 249
    goto :goto_0

    .line 244
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local p0    # "this":Lcom/sec/internal/ims/options/CapabilityProvider;
    .end local p1    # "remote":Lcom/sec/ims/util/ImsUri;
    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 245
    .restart local p0    # "this":Lcom/sec/internal/ims/options/CapabilityProvider;
    .restart local p1    # "remote":Lcom/sec/ims/util/ImsUri;
    :catch_0
    move-exception v0

    .line 246
    .local v0, "e":Ljava/lang/InterruptedException;
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 250
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    return-void
.end method

.method private wakeup()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 254
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 255
    monitor-exit v0

    .line 256
    return-void

    .line 255
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public createCallComposerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 988
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "has call composer feature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 990
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callcomposer\""

    aput-object v2, v0, v1

    .line 992
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 989
    return-object v0
.end method

.method public createChatbotCommunicationRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 1035
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1036
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.iari-ref=\"urn%3Aurn-7%3A3gpp-application.ims.iari.rcs.chatbot\""

    aput-object v2, v0, v1

    .line 1037
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 1035
    return-object v0
.end method

.method public createChatbotSlmRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 1043
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1044
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.iari-ref=\"urn%3Aurn-7%3A3gpp-application.ims.iari.rcs.chatbot.sa\""

    aput-object v2, v0, v1

    .line 1045
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 1043
    return-object v0
.end method

.method public createExtendedbotRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 1051
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1052
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.iari-ref=\"urn%3Aurn-7%3A3gpp-application.ims.iari.rcs.xbotmessage\""

    aput-object v2, v0, v1

    .line 1053
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 1051
    return-object v0
.end method

.method public createFtInGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 861
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 862
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "ft-in-group-chat"

    aput-object v2, v0, v1

    .line 865
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.filetransfer.action.FILE_TRANSFER"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 861
    return-object v0
.end method

.method public createFtSfGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 877
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 878
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_SF_GROUP_CHAT:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 880
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.filetransfer.action.FILE_TRANSFER"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 877
    return-object v0
.end method

.method public createGeoPushViaSMSRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 908
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 909
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 910
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 908
    return-object v0
.end method

.method public createGeolocationPushRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 900
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 901
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_GEOLOCATION_PUSH:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 902
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 900
    return-object v0
.end method

.method public createImageCameraShareRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 970
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    .line 971
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_ISH:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.contentsharing.action.IMAGE_SHARE_CAMERA"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    const-string v2, "Take a picture"

    aput-object v2, v0, v1

    .line 970
    return-object v0
.end method

.method public createImageFileShareRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 961
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    .line 962
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_ISH:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.contentsharing.action.IMAGE_SHARE_FILE"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    const-string v2, "Picture"

    aput-object v2, v0, v1

    .line 961
    return-object v0
.end method

.method public createIntegratedMessageRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 916
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 917
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_INTEGRATED_MSG:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    aput-object v2, v0, v1

    .line 916
    return-object v0
.end method

.method public createPostCallRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 1024
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "has post call feature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1025
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1026
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.callunanswered\""

    aput-object v2, v0, v1

    .line 1028
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 1025
    return-object v0
.end method

.method public createShareVideoRow(IZLjava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;

    .line 952
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Object;

    .line 953
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/ims/options/Capabilities;->FEATURE_TAG_VSH:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const-string v2, "com.samsung.rcs.contentsharing.action.VIDEO_SHARE_CAMERA"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "android.intent.category.DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    const-string v2, "Live video"

    aput-object v2, v0, v1

    .line 952
    return-object v0
.end method

.method public createSharedMapRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 1000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "has shared map feature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1001
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1002
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedmap\""

    aput-object v2, v0, v1

    .line 1004
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 1001
    return-object v0
.end method

.method public createSharedSketchRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 3
    .param p1, "id"    # I
    .param p2, "enabled"    # Z
    .param p3, "sip"    # Ljava/lang/String;
    .param p4, "displayName"    # Ljava/lang/String;
    .param p5, "additionalInfo"    # Ljava/lang/String;
    .param p6, "number"    # Ljava/lang/String;

    .line 1012
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "has shared sketch feature: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CapabilityProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/Object;

    .line 1014
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "+g.3gpp.icsi-ref=\"urn%3Aurn-7%3A3gpp-service.ims.icsi.gsma.sharedsketch\""

    aput-object v2, v0, v1

    .line 1016
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-object v2, v0, v1

    const/4 v1, 0x4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    aput-object p3, v0, v1

    const/4 v1, 0x6

    aput-object p4, v0, v1

    const/4 v1, 0x7

    aput-object p5, v0, v1

    const/16 v1, 0x8

    aput-object p6, v0, v1

    .line 1013
    return-object v0
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 1175
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 1176
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1163
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 1164
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1169
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 1170
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCreate()Z
    .locals 7

    .line 113
    const-string v0, "CapabilityProvider"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    .line 117
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mAsyncResults:Ljava/util/Map;

    .line 119
    new-instance v1, Landroid/content/UriMatcher;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    .line 120
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string v3, "com.samsung.rcs.serviceprovider"

    const-string v4, "lookup/*/#"

    const/4 v5, 0x2

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 121
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const/4 v4, 0x1

    const-string v5, "lookup/*"

    invoke-virtual {v1, v3, v5, v4}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 122
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v5, "sip/*"

    const/4 v6, 0x3

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 123
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string v5, "incall/*"

    const/4 v6, 0x4

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 124
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v5, "own"

    const/4 v6, 0x5

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 125
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v5, "rcs_enabled_static"

    const/4 v6, 0x6

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 126
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v5, "operator_rcs_version"

    const/4 v6, 0x7

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 127
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    const-string/jumbo v5, "rcs_big_data/*"

    const/16 v6, 0x8

    invoke-virtual {v1, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 130
    const-string v1, "Connecting to CapabilityDiscoveryService."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 132
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "com.sec.imsservice"

    const-string v3, "com.sec.internal.ims.imsservice.CapabilityService"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    new-instance v1, Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;-><init>(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mReceiver:Lcom/sec/internal/ims/options/CapabilityProvider$ShareServiceBroadcastReceiver;

    .line 137
    new-instance v1, Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    const/16 v5, 0x40

    invoke-direct {v1, v3, v5}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    .line 139
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mPhoneStateManager:Lcom/sec/internal/ims/util/ImsPhoneStateManager;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/util/ImsPhoneStateManager;->registerListener(Landroid/telephony/PhoneStateListener;)V

    .line 141
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    .line 142
    const-string v3, "connectivity"

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    iput-object v1, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 143
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 144
    invoke-virtual {v1, v4}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 145
    const/16 v3, 0xc

    invoke-virtual {v1, v3}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 146
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 147
    .local v1, "request":Landroid/net/NetworkRequest;
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mWifiStateListener:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v3, v1, v5}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 149
    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    new-instance v5, Lcom/sec/internal/ims/options/CapabilityProvider$1;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/options/CapabilityProvider$1;-><init>(Lcom/sec/internal/ims/options/CapabilityProvider;)V

    sget-object v6, Lcom/sec/ims/extensions/ContextExt;->CURRENT_OR_SELF:Landroid/os/UserHandle;

    invoke-static {v3, v0, v5, v4, v6}, Lcom/sec/ims/extensions/ContextExt;->bindServiceAsUser(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    .line 235
    return v2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 32
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 269
    move-object/from16 v14, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "query(Uri, String[], String, String[], String) - uri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", selection: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v15, p3

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", args: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-static/range {p4 .. p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 269
    const-string v8, "CapabilityProvider"

    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget-object v0, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    if-nez v0, :cond_0

    .line 275
    const-string/jumbo v0, "query before provider was started! Returning empty response"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v2, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    return-object v0

    .line 281
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/options/CapabilityProvider;->OPTIONS_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v13

    .line 283
    .local v13, "split":[Ljava/lang/String;
    const/4 v0, 0x0

    aget-object v2, v13, v0

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    .line 284
    .end local p1    # "uri":Landroid/net/Uri;
    .local v12, "uri":Landroid/net/Uri;
    invoke-virtual {v12}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v11

    .line 285
    .local v11, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v16

    .line 287
    .local v16, "pathListSize":I
    array-length v1, v13

    const/4 v2, 0x2

    const/4 v10, 0x1

    if-ne v1, v2, :cond_1

    aget-object v1, v13, v10

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    move-object v7, v1

    .line 288
    .local v7, "extraString":Ljava/lang/String;
    invoke-direct {v14, v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->getRequeryStrategyId(Ljava/lang/String;)Lcom/sec/ims/options/CapabilityRefreshType;

    move-result-object v5

    .line 290
    .local v5, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    invoke-static {v12}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v4

    .line 292
    .local v4, "phoneId":I
    iget-object v1, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v1, v12}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1

    const-string v17, "fresh;"

    const-string/jumbo v18, "remote_offline;"

    const-string/jumbo v6, "true"

    const-string v19, "false"

    const-string v9, ""

    packed-switch v1, :pswitch_data_0

    .line 748
    move-object/from16 v25, v12

    .line 749
    .end local v12    # "uri":Landroid/net/Uri;
    .local v25, "uri":Landroid/net/Uri;
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UNDEFINED CATEGORY! | Operation for uri: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 748
    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 751
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 753
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 752
    const-string v2, "Operation not supported for uri: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 699
    .end local v25    # "uri":Landroid/net/Uri;
    .restart local v12    # "uri":Landroid/net/Uri;
    :pswitch_0
    nop

    .line 700
    invoke-virtual {v12}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 699
    const-string v9, "N_RCS_BIG_DATA | Operation for uri: "

    invoke-virtual {v9, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 702
    new-instance v1, Landroid/database/MatrixCursor;

    const-string v9, "RemoteRcsStatus"

    const-string v2, "RemoteLegacyLatching"

    const-string v0, "PhoneNumber"

    filled-new-array {v9, v2, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 704
    .local v1, "mc":Landroid/database/MatrixCursor;
    const/4 v2, 0x0

    .line 705
    .local v2, "remoteRcsStatus":Ljava/lang/String;
    const/4 v9, 0x0

    .line 706
    .local v9, "remoteLegacyLatching":Z
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v10

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 709
    .local v3, "phoneNumber":Ljava/lang/String;
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v10, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    .line 710
    .local v0, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    const/4 v10, 0x1

    invoke-virtual {v0, v3, v10}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v24

    move-object/from16 v10, v24

    .line 712
    .local v10, "normalizedUri":Lcom/sec/ims/util/ImsUri;
    move-object/from16 p1, v0

    .end local v0    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .local p1, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    iget-object v0, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    sget-object v24, Lcom/sec/ims/options/CapabilityRefreshType;->DISABLED:Lcom/sec/ims/options/CapabilityRefreshType;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_4

    .line 713
    move-object/from16 v25, v2

    .end local v2    # "remoteRcsStatus":Ljava/lang/String;
    .local v25, "remoteRcsStatus":Ljava/lang/String;
    :try_start_1
    invoke-virtual/range {v24 .. v24}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v2

    .line 712
    invoke-interface {v0, v10, v2, v4}, Lcom/sec/ims/options/ICapabilityService;->getCapabilities(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/ims/options/Capabilities;

    move-result-object v0
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_3

    .line 714
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    if-nez v0, :cond_2

    .line 715
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N_RCS_BIG_DATA: Capabilities not found for "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0

    .line 717
    return-object v1

    .line 742
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .end local p1    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    :catch_0
    move-exception v0

    move-object/from16 v24, v5

    move-object/from16 v2, v25

    goto/16 :goto_4

    .line 720
    .restart local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .restart local p1    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    :cond_2
    :try_start_3
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->hasNoRcsFeatures()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 721
    const/4 v2, 0x0

    move-object/from16 v24, v5

    move-object/from16 v28, v6

    .end local v25    # "remoteRcsStatus":Ljava/lang/String;
    .restart local v2    # "remoteRcsStatus":Ljava/lang/String;
    goto :goto_2

    .line 723
    .end local v2    # "remoteRcsStatus":Ljava/lang/String;
    .restart local v25    # "remoteRcsStatus":Ljava/lang/String;
    :cond_3
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getAvailableFeatures()J

    move-result-wide v26

    .line 724
    .local v26, "mAvailableFeatures":J
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_3

    move-object/from16 v24, v5

    move-object/from16 v28, v6

    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v24, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    int-to-long v5, v2

    cmp-long v2, v26, v5

    if-eqz v2, :cond_4

    :try_start_4
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NON_RCS_USER:I

    int-to-long v5, v2

    cmp-long v2, v26, v5

    if-eqz v2, :cond_4

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_NOT_UPDATED:I
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_1

    int-to-long v5, v2

    cmp-long v2, v26, v5

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    goto :goto_1

    .line 742
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .end local v26    # "mAvailableFeatures":J
    .end local p1    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    :catch_1
    move-exception v0

    move-object/from16 v2, v25

    goto :goto_4

    .line 724
    .restart local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .restart local v26    # "mAvailableFeatures":J
    .restart local p1    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    :cond_4
    const/4 v2, 0x0

    .line 728
    .local v2, "isAvailable":Z
    :goto_1
    if-eqz v2, :cond_5

    .line 729
    move-object/from16 v5, v17

    move-object v2, v5

    .end local v25    # "remoteRcsStatus":Ljava/lang/String;
    .local v5, "remoteRcsStatus":Ljava/lang/String;
    goto :goto_2

    .line 731
    .end local v5    # "remoteRcsStatus":Ljava/lang/String;
    .restart local v25    # "remoteRcsStatus":Ljava/lang/String;
    :cond_5
    move-object/from16 v5, v18

    move-object v2, v5

    .line 734
    .end local v25    # "remoteRcsStatus":Ljava/lang/String;
    .end local v26    # "mAvailableFeatures":J
    .local v2, "remoteRcsStatus":Ljava/lang/String;
    :goto_2
    :try_start_5
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getLegacyLatching()Z

    move-result v5

    move v9, v5

    .line 736
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N_RCS_BIG_DATA: remoteRcsStatus = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", remoteLegacyLatching = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", phoneNumber = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    .line 741
    if-eqz v9, :cond_6

    goto :goto_3

    :cond_6
    move-object/from16 v28, v19

    :goto_3
    const/4 v6, 0x1

    aput-object v28, v5, v6

    const/4 v6, 0x2

    aput-object v3, v5, v6

    .line 740
    invoke-virtual {v1, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_5} :catch_2

    .line 744
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v10    # "normalizedUri":Lcom/sec/ims/util/ImsUri;
    .end local p1    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    goto :goto_5

    .line 742
    :catch_2
    move-exception v0

    goto :goto_4

    .end local v2    # "remoteRcsStatus":Ljava/lang/String;
    .end local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v5, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v25    # "remoteRcsStatus":Ljava/lang/String;
    :catch_3
    move-exception v0

    move-object/from16 v24, v5

    move-object/from16 v2, v25

    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    goto :goto_4

    .end local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v25    # "remoteRcsStatus":Ljava/lang/String;
    .restart local v2    # "remoteRcsStatus":Ljava/lang/String;
    .restart local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :catch_4
    move-exception v0

    move-object/from16 v25, v2

    move-object/from16 v24, v5

    .line 743
    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :goto_4
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 745
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_5
    return-object v1

    .line 690
    .end local v1    # "mc":Landroid/database/MatrixCursor;
    .end local v2    # "remoteRcsStatus":Ljava/lang/String;
    .end local v3    # "phoneNumber":Ljava/lang/String;
    .end local v9    # "remoteLegacyLatching":Z
    .end local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :pswitch_1
    const-string v0, "N_OPERATOR_RCS_VERSION"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "OperatorRcsVersion"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 693
    .local v0, "mc":Landroid/database/MatrixCursor;
    iget-object v1, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    .line 694
    const-string/jumbo v2, "rcs_phase_version"

    invoke-static {v1, v4, v2, v9}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 695
    .local v1, "rcsPhaseVersion":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-virtual {v0, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 696
    return-object v0

    .line 645
    .end local v0    # "mc":Landroid/database/MatrixCursor;
    .end local v1    # "rcsPhaseVersion":Ljava/lang/String;
    :pswitch_2
    move-object/from16 v24, v5

    move-object/from16 v28, v6

    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    const-string v0, "N_RCS_ENABLED_STATIC"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 646
    new-instance v0, Landroid/database/MatrixCursor;

    const-string v1, "EnableRCS"

    const-string v2, "EnableRCSchat"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 647
    .restart local v0    # "mc":Landroid/database/MatrixCursor;
    const/4 v1, 0x0

    .line 648
    .local v1, "isEnableRcs":Z
    const/4 v2, 0x0

    .line 650
    .local v2, "isEnableRcsChat":Z
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityFeatureEnabled()Z

    move-result v3

    const-string v5, ", isEnableRcsChat = "

    if-eqz v3, :cond_b

    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil;->isSimMobilityActivated(I)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 651
    iget-object v3, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    invoke-static {v3, v4}, Lcom/sec/internal/ims/settings/ImsProfileLoaderInternal;->getProfileList(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v3

    .line 652
    .local v3, "profileList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    if-eqz v3, :cond_8

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_8

    .line 653
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/ims/settings/ImsProfile;

    .line 654
    .local v9, "profile":Lcom/sec/ims/settings/ImsProfile;
    if-eqz v9, :cond_7

    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 655
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcs()Z

    move-result v1

    .line 656
    invoke-virtual {v9}, Lcom/sec/ims/settings/ImsProfile;->getEnableRcsChat()Z

    move-result v2

    .line 657
    goto :goto_7

    .line 659
    .end local v9    # "profile":Lcom/sec/ims/settings/ImsProfile;
    :cond_7
    goto :goto_6

    .line 662
    :cond_8
    :goto_7
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SimMobility, isEnableRcs = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    .line 664
    if-eqz v1, :cond_9

    move-object/from16 v6, v28

    goto :goto_8

    :cond_9
    move-object/from16 v6, v19

    :goto_8
    const/4 v8, 0x0

    aput-object v6, v5, v8

    .line 665
    if-eqz v2, :cond_a

    goto :goto_9

    :cond_a
    move-object/from16 v28, v19

    :goto_9
    const/4 v6, 0x1

    aput-object v28, v5, v6

    .line 663
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 666
    return-object v0

    .line 670
    .end local v3    # "profileList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/settings/ImsProfile;>;"
    :cond_b
    invoke-static {v4}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimManagerFromSimSlot(I)Lcom/sec/internal/ims/imsservice/SimManager;

    move-result-object v3

    .line 671
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    iget-object v6, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mContext:Landroid/content/Context;

    invoke-static {v6, v3}, Lcom/sec/internal/ims/util/CscParser;->getCscImsSetting(Landroid/content/Context;Lcom/sec/internal/ims/imsservice/ISimManager;)Landroid/content/ContentValues;

    move-result-object v6

    .line 672
    .local v6, "cscSettings":Landroid/content/ContentValues;
    if-eqz v6, :cond_c

    invoke-virtual {v6}, Landroid/content/ContentValues;->size()I

    move-result v9

    if-lez v9, :cond_c

    .line 673
    const-string v9, "EnableRCS"

    .line 674
    .local v9, "enableRcs":Ljava/lang/String;
    const-string v10, "EnableRCSchat"

    .line 676
    .local v10, "enableRcsChat":Ljava/lang/String;
    move/from16 p1, v1

    move/from16 v17, v2

    const/4 v1, 0x0

    .end local v1    # "isEnableRcs":Z
    .end local v2    # "isEnableRcsChat":Z
    .local v17, "isEnableRcsChat":Z
    .local p1, "isEnableRcs":Z
    invoke-static {v6, v9, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v2

    .line 677
    .end local p1    # "isEnableRcs":Z
    .local v2, "isEnableRcs":Z
    move-object/from16 v18, v3

    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .local v18, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-static {v6, v10, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getBooleanValue(Landroid/content/ContentValues;Ljava/lang/String;Z)Z

    move-result v3

    .line 678
    .end local v17    # "isEnableRcsChat":Z
    .local v3, "isEnableRcsChat":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v6

    .end local v6    # "cscSettings":Landroid/content/ContentValues;
    .local v22, "cscSettings":Landroid/content/ContentValues;
    const-string v6, "Customer, isEnableRcs = "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    .end local v9    # "enableRcs":Ljava/lang/String;
    .end local v10    # "enableRcsChat":Ljava/lang/String;
    move/from16 v17, v3

    goto :goto_a

    .line 672
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v22    # "cscSettings":Landroid/content/ContentValues;
    .restart local v1    # "isEnableRcs":Z
    .local v2, "isEnableRcsChat":Z
    .local v3, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v6    # "cscSettings":Landroid/content/ContentValues;
    :cond_c
    move/from16 p1, v1

    move/from16 v17, v2

    move-object/from16 v18, v3

    move-object/from16 v22, v6

    .line 680
    .end local v1    # "isEnableRcs":Z
    .end local v2    # "isEnableRcsChat":Z
    .end local v3    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v6    # "cscSettings":Landroid/content/ContentValues;
    .restart local v17    # "isEnableRcsChat":Z
    .restart local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .restart local v22    # "cscSettings":Landroid/content/ContentValues;
    .restart local p1    # "isEnableRcs":Z
    const-string v1, "cscSettings is null, isEnableRcs = false, isEnableRcsChat = false"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move/from16 v2, p1

    .line 683
    .end local p1    # "isEnableRcs":Z
    .local v2, "isEnableRcs":Z
    :goto_a
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 684
    if-eqz v2, :cond_d

    move-object/from16 v3, v28

    goto :goto_b

    :cond_d
    move-object/from16 v3, v19

    :goto_b
    const/4 v5, 0x0

    aput-object v3, v1, v5

    .line 685
    if-eqz v17, :cond_e

    goto :goto_c

    :cond_e
    move-object/from16 v28, v19

    :goto_c
    const/4 v3, 0x1

    aput-object v28, v1, v3

    .line 683
    invoke-virtual {v0, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 687
    return-object v0

    .line 571
    .end local v0    # "mc":Landroid/database/MatrixCursor;
    .end local v2    # "isEnableRcs":Z
    .end local v17    # "isEnableRcsChat":Z
    .end local v18    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v22    # "cscSettings":Landroid/content/ContentValues;
    .end local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :pswitch_3
    move-object/from16 v24, v5

    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    invoke-virtual {v12}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "N_OWN_CAPS | Operation for uri: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v10, v0

    .line 575
    .local v10, "mc":Landroid/database/MatrixCursor;
    :try_start_6
    iget-object v0, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    invoke-interface {v0, v4}, Lcom/sec/ims/options/ICapabilityService;->getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;

    move-result-object v0

    .line 576
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    if-nez v0, :cond_f

    .line 577
    return-object v10

    .line 580
    :cond_f
    move-object v1, v9

    .line 581
    .local v1, "ownUri":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_9

    if-eqz v2, :cond_10

    .line 582
    :try_start_7
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_7} :catch_5

    move-object v1, v2

    move-object v8, v1

    goto :goto_d

    .line 638
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v1    # "ownUri":Ljava/lang/String;
    :catch_5
    move-exception v0

    move v15, v4

    move-object/from16 v20, v7

    move-object v5, v10

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-object/from16 v19, v24

    move-object/from16 v24, v11

    goto/16 :goto_13

    .line 581
    .restart local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v1    # "ownUri":Ljava/lang/String;
    :cond_10
    move-object v8, v1

    .line 585
    .end local v1    # "ownUri":Ljava/lang/String;
    .local v8, "ownUri":Ljava/lang/String;
    :goto_d
    :try_start_8
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_11

    move-object v6, v9

    goto :goto_e

    .line 586
    :cond_11
    const-string v1, "local_offline;"

    move-object v6, v1

    :goto_e
    nop

    .line 587
    .local v6, "additionalInfo":Ljava/lang/String;
    const/4 v2, 0x0

    .line 588
    .local v2, "rowId":I
    add-int/lit8 v9, v2, 0x1

    .end local v2    # "rowId":I
    .local v9, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    .line 589
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_8} :catch_9

    if-nez v1, :cond_13

    :try_start_9
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    .line 590
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_9} :catch_5

    if-eqz v1, :cond_12

    goto :goto_f

    :cond_12
    const/4 v3, 0x0

    goto :goto_10

    :cond_13
    :goto_f
    const/4 v3, 0x1

    .line 591
    :goto_10
    :try_start_a
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v17
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_a} :catch_9

    .line 588
    move-object/from16 v1, p0

    move v15, v4

    .end local v4    # "phoneId":I
    .local v15, "phoneId":I
    move-object v4, v8

    move-object/from16 v19, v24

    .end local v24    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v19, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    move-object/from16 v20, v7

    .end local v7    # "extraString":Ljava/lang/String;
    .local v20, "extraString":Ljava/lang/String;
    move-object/from16 v7, v17

    :try_start_b
    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createImRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 592
    add-int/lit8 v1, v9, 0x1

    .end local v9    # "rowId":I
    .local v1, "rowId":I
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v0, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_b} :catch_8

    if-nez v2, :cond_15

    :try_start_c
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    .line 593
    invoke-virtual {v0, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_c} :catch_6

    if-eqz v2, :cond_14

    goto :goto_11

    :cond_14
    const/16 v21, 0x0

    goto :goto_12

    .line 638
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v1    # "rowId":I
    .end local v6    # "additionalInfo":Ljava/lang/String;
    .end local v8    # "ownUri":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object v5, v10

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    goto/16 :goto_13

    .line 593
    .restart local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v1    # "rowId":I
    .restart local v6    # "additionalInfo":Ljava/lang/String;
    .restart local v8    # "ownUri":Ljava/lang/String;
    :cond_15
    :goto_11
    const/16 v21, 0x1

    .line 594
    :goto_12
    :try_start_d
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v3
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_d} :catch_8

    .line 592
    move-object/from16 v7, p0

    move-object v4, v8

    .end local v8    # "ownUri":Ljava/lang/String;
    .local v4, "ownUri":Ljava/lang/String;
    move v8, v9

    move/from16 v9, v21

    move-object v5, v10

    .end local v10    # "mc":Landroid/database/MatrixCursor;
    .local v5, "mc":Landroid/database/MatrixCursor;
    move-object v10, v4

    move-object/from16 v24, v11

    .end local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v24, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object v11, v2

    move-object/from16 v25, v12

    .end local v12    # "uri":Landroid/net/Uri;
    .local v25, "uri":Landroid/net/Uri;
    move-object v12, v6

    move-object/from16 v26, v13

    .end local v13    # "split":[Ljava/lang/String;
    .local v26, "split":[Ljava/lang/String;
    move-object v13, v3

    :try_start_e
    invoke-direct/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 595
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    .line 596
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    .line 597
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 595
    move-object/from16 v7, p0

    move v8, v1

    move-object v10, v4

    move-object v12, v6

    invoke-direct/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtHttpRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 598
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v1    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    .line 599
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    .line 600
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 598
    move-object/from16 v7, p0

    move v8, v2

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtInGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 601
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_STANDALONE_MSG:I

    .line 602
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    .line 603
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 601
    move-object/from16 v7, p0

    move v8, v1

    move-object v10, v4

    move-object v12, v6

    invoke-direct/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSlmRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 604
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v1    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    .line 605
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 604
    invoke-virtual {v14, v2, v3, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeolocationPushRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 606
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    .line 607
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 606
    invoke-virtual {v14, v1, v3, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeoPushViaSMSRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 608
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v1    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_COMMUNICATION:J

    .line 609
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    .line 608
    invoke-virtual {v14, v2, v3, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createChatbotCommunicationRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 610
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_STANDALONE_MSG:J

    .line 611
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    .line 610
    invoke-virtual {v14, v1, v3, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createChatbotSlmRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 612
    add-int/lit8 v8, v2, 0x1

    .end local v2    # "rowId":I
    .local v8, "rowId":I
    sget-wide v9, Lcom/sec/ims/options/Capabilities;->FEATURE_CHATBOT_EXTENDED_MSG:J

    .line 613
    invoke-virtual {v0, v9, v10}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v1

    .line 612
    invoke-virtual {v14, v2, v1, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createExtendedbotRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 614
    add-int/lit8 v1, v8, 0x1

    .end local v8    # "rowId":I
    .restart local v1    # "rowId":I
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    .line 615
    invoke-virtual {v0, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    .line 616
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 614
    move-object/from16 v7, p0

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtSfGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 617
    add-int/lit8 v8, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v8    # "rowId":I
    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_INTEGRATED_MSG:I

    .line 618
    invoke-virtual {v0, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    .line 617
    invoke-virtual {v14, v1, v2, v4}, Lcom/sec/internal/ims/options/CapabilityProvider;->createIntegratedMessageRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 619
    add-int/lit8 v1, v8, 0x1

    .end local v8    # "rowId":I
    .restart local v1    # "rowId":I
    sget-wide v2, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    .line 620
    invoke-virtual {v0, v2, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v9

    .line 621
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 619
    move-object/from16 v7, p0

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createCallComposerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 622
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    .line 623
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v9

    .line 624
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 622
    move-object/from16 v7, p0

    move v8, v1

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSharedMapRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 625
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v1    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    .line 626
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v9

    .line 627
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 625
    move-object/from16 v7, p0

    move v8, v2

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSharedSketchRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 628
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    .line 629
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v9

    .line 630
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 628
    move-object/from16 v7, p0

    move v8, v1

    move-object v10, v4

    move-object v12, v6

    invoke-virtual/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createPostCallRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 631
    add-int/lit8 v1, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v1    # "rowId":I
    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_STICKER:I

    .line 632
    invoke-virtual {v0, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    .line 633
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 631
    move-object/from16 v7, p0

    move v8, v2

    move-object v10, v4

    move-object v12, v6

    invoke-direct/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createStickerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 634
    add-int/lit8 v2, v1, 0x1

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    sget-wide v7, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    .line 635
    invoke-virtual {v0, v7, v8}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v9

    .line 636
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v13

    .line 634
    move-object/from16 v7, p0

    move v8, v1

    move-object v10, v4

    move-object v12, v6

    invoke-direct/range {v7 .. v13}, Lcom/sec/internal/ims/options/CapabilityProvider;->createPublicMsgRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_e} :catch_7

    .line 640
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v2    # "rowId":I
    .end local v4    # "ownUri":Ljava/lang/String;
    .end local v6    # "additionalInfo":Ljava/lang/String;
    goto :goto_14

    .line 638
    :catch_7
    move-exception v0

    goto :goto_13

    .end local v5    # "mc":Landroid/database/MatrixCursor;
    .end local v24    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v25    # "uri":Landroid/net/Uri;
    .end local v26    # "split":[Ljava/lang/String;
    .restart local v10    # "mc":Landroid/database/MatrixCursor;
    .restart local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "uri":Landroid/net/Uri;
    .restart local v13    # "split":[Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object v5, v10

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    .end local v10    # "mc":Landroid/database/MatrixCursor;
    .end local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "split":[Ljava/lang/String;
    .restart local v5    # "mc":Landroid/database/MatrixCursor;
    .restart local v24    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v25    # "uri":Landroid/net/Uri;
    .restart local v26    # "split":[Ljava/lang/String;
    goto :goto_13

    .end local v5    # "mc":Landroid/database/MatrixCursor;
    .end local v15    # "phoneId":I
    .end local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v20    # "extraString":Ljava/lang/String;
    .end local v25    # "uri":Landroid/net/Uri;
    .end local v26    # "split":[Ljava/lang/String;
    .local v4, "phoneId":I
    .restart local v7    # "extraString":Ljava/lang/String;
    .restart local v10    # "mc":Landroid/database/MatrixCursor;
    .restart local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "uri":Landroid/net/Uri;
    .restart local v13    # "split":[Ljava/lang/String;
    .local v24, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :catch_9
    move-exception v0

    move v15, v4

    move-object/from16 v20, v7

    move-object v5, v10

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-object/from16 v19, v24

    move-object/from16 v24, v11

    .line 639
    .end local v4    # "phoneId":I
    .end local v7    # "extraString":Ljava/lang/String;
    .end local v10    # "mc":Landroid/database/MatrixCursor;
    .end local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "split":[Ljava/lang/String;
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v5    # "mc":Landroid/database/MatrixCursor;
    .restart local v15    # "phoneId":I
    .restart local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v20    # "extraString":Ljava/lang/String;
    .local v24, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v25    # "uri":Landroid/net/Uri;
    .restart local v26    # "split":[Ljava/lang/String;
    :goto_13
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 642
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_14
    return-object v5

    .line 489
    .end local v15    # "phoneId":I
    .end local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v20    # "extraString":Ljava/lang/String;
    .end local v24    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v25    # "uri":Landroid/net/Uri;
    .end local v26    # "split":[Ljava/lang/String;
    .restart local v4    # "phoneId":I
    .local v5, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v7    # "extraString":Ljava/lang/String;
    .restart local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v12    # "uri":Landroid/net/Uri;
    .restart local v13    # "split":[Ljava/lang/String;
    :pswitch_4
    move v15, v4

    move-object/from16 v19, v5

    move-object/from16 v20, v7

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    .line 490
    .end local v4    # "phoneId":I
    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v7    # "extraString":Ljava/lang/String;
    .end local v11    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "split":[Ljava/lang/String;
    .restart local v15    # "phoneId":I
    .restart local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v20    # "extraString":Ljava/lang/String;
    .restart local v24    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v25    # "uri":Landroid/net/Uri;
    .restart local v26    # "split":[Ljava/lang/String;
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 489
    const-string v1, "N_INCALL_SERVICE | Operation for uri: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    move-object/from16 v10, v24

    .end local v24    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v10, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 494
    .local v1, "phoneNumber":Ljava/lang/String;
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v2, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->INCALL_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v2, v0

    .line 497
    .local v2, "mc":Landroid/database/MatrixCursor;
    :try_start_f
    invoke-static {}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->getInstance()Lcom/sec/internal/ims/util/UriGeneratorFactory;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;->RCS_URI:Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/util/UriGeneratorFactory;->get(Lcom/sec/internal/ims/util/UriGenerator$URIServiceType;)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    .line 498
    .local v0, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    .line 500
    .local v3, "teluri":Lcom/sec/ims/util/ImsUri;
    iget-object v4, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    .line 501
    invoke-virtual/range {v19 .. v19}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v5

    .line 500
    invoke-interface {v4, v3, v5, v15}, Lcom/sec/ims/options/ICapabilityService;->getCapabilities(Lcom/sec/ims/util/ImsUri;II)Lcom/sec/ims/options/Capabilities;

    move-result-object v4

    .line 502
    .local v4, "capex":Lcom/sec/ims/options/Capabilities;
    sget-object v5, Lcom/sec/ims/options/CapabilityRefreshType;->ALWAYS_FORCE_REFRESH:Lcom/sec/ims/options/CapabilityRefreshType;
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_f} :catch_b

    move-object/from16 v11, v19

    .end local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v11, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :try_start_10
    invoke-virtual {v11, v5}, Lcom/sec/ims/options/CapabilityRefreshType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 503
    invoke-direct {v14, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->waitForUpdate(Lcom/sec/ims/util/ImsUri;)V

    .line 504
    invoke-direct {v14, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->getAsyncCapexResult(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    move-object v4, v5

    .line 506
    :cond_16
    if-nez v4, :cond_17

    .line 507
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N_INCALL_SERVICE: Capabilities not found for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    iput-object v3, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mLastInCallUri:Lcom/sec/ims/util/ImsUri;

    .line 510
    return-object v2

    .line 513
    :cond_17
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    iput-object v5, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mLastInCallUri:Lcom/sec/ims/util/ImsUri;

    .line 514
    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    invoke-virtual {v4, v5}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v5

    if-nez v5, :cond_18

    sget v5, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    .line 515
    invoke-virtual {v4, v5}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v5

    if-nez v5, :cond_18

    .line 516
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N_INCALL_SERVICE: No hasFeature for ish, vsh "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    return-object v2

    .line 521
    :cond_18
    iget-object v5, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    invoke-interface {v5, v15}, Lcom/sec/ims/options/ICapabilityService;->getOwnCapabilities(I)Lcom/sec/ims/options/Capabilities;

    move-result-object v5

    .line 522
    .local v5, "capex_own":Lcom/sec/ims/options/Capabilities;
    if-nez v5, :cond_19

    .line 523
    const-string v6, "N_INCALL_SERVICE: own capex is null"

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return-object v2

    .line 525
    :cond_19
    invoke-virtual {v5}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v6

    if-nez v6, :cond_1a

    .line 526
    const-string v6, "N_INCALL_SERVICE: own capex is not available"

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 527
    return-object v2

    .line 528
    :cond_1a
    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    invoke-virtual {v5, v6}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v6

    if-nez v6, :cond_1b

    sget v6, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    .line 529
    invoke-virtual {v5, v6}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v6

    if-nez v6, :cond_1b

    .line 530
    const-string v6, "N_INCALL_SERVICE: No hasFeature for ish, vsh in own capex"

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    return-object v2

    .line 535
    :cond_1b
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "N_INCALL_SERVICE: ready_ish = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v7, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_ish:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", ready_vsh = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v7, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 538
    iget v6, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mDataNetworkType:I

    const/4 v7, 0x3

    if-ne v6, v7, :cond_1c

    iget-boolean v6, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mIsWifiConnected:Z

    if-nez v6, :cond_1c

    .line 540
    const/4 v12, 0x0

    sput-boolean v12, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    .line 543
    :cond_1c
    const/4 v6, 0x0

    .line 544
    .local v6, "hasfeature_ish":Z
    sget-boolean v7, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_ish:Z

    if-eqz v7, :cond_1d

    sget v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    invoke-virtual {v4, v7}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v7

    if-eqz v7, :cond_1d

    sget v7, Lcom/sec/ims/options/Capabilities;->FEATURE_ISH:I

    .line 545
    invoke-virtual {v5, v7}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v7

    if-eqz v7, :cond_1d

    .line 546
    const/4 v6, 0x1

    .line 549
    :cond_1d
    const/4 v7, 0x0

    .line 550
    .local v7, "hasfeature_vsh":Z
    sget-boolean v9, Lcom/sec/internal/ims/options/CapabilityProvider;->ready_vsh:Z

    if-eqz v9, :cond_1e

    sget v9, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    invoke-virtual {v4, v9}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    if-eqz v9, :cond_1e

    sget v9, Lcom/sec/ims/options/Capabilities;->FEATURE_VSH:I

    .line 551
    invoke-virtual {v5, v9}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v9

    if-eqz v9, :cond_1e

    .line 552
    const/4 v7, 0x1

    .line 555
    :cond_1e
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "N_INCALL_SERVICE : hasfeature_ish = "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 557
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "N_INCALL_SERVICE : hasfeature_vsh = "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 560
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v8

    .line 561
    .local v8, "remoteUri":Ljava/lang/String;
    const/4 v9, 0x0

    .line 562
    .restart local v9    # "rowId":I
    add-int/lit8 v12, v9, 0x1

    .end local v9    # "rowId":I
    .local v12, "rowId":I
    invoke-virtual {v14, v9, v7, v8}, Lcom/sec/internal/ims/options/CapabilityProvider;->createShareVideoRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 563
    add-int/lit8 v9, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v9    # "rowId":I
    invoke-virtual {v14, v12, v6, v8}, Lcom/sec/internal/ims/options/CapabilityProvider;->createImageFileShareRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v2, v12}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 564
    add-int/lit8 v12, v9, 0x1

    .end local v9    # "rowId":I
    .restart local v12    # "rowId":I
    invoke-virtual {v14, v9, v6, v8}, Lcom/sec/internal/ims/options/CapabilityProvider;->createImageCameraShareRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_10} :catch_a

    .line 567
    .end local v0    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .end local v3    # "teluri":Lcom/sec/ims/util/ImsUri;
    .end local v4    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v5    # "capex_own":Lcom/sec/ims/options/Capabilities;
    .end local v6    # "hasfeature_ish":Z
    .end local v7    # "hasfeature_vsh":Z
    .end local v8    # "remoteUri":Ljava/lang/String;
    .end local v12    # "rowId":I
    goto :goto_16

    .line 565
    :catch_a
    move-exception v0

    goto :goto_15

    .end local v11    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :catch_b
    move-exception v0

    move-object/from16 v11, v19

    .line 566
    .end local v19    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v11    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    :goto_15
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 568
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_16
    return-object v2

    .line 374
    .end local v1    # "phoneNumber":Ljava/lang/String;
    .end local v2    # "mc":Landroid/database/MatrixCursor;
    .end local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v15    # "phoneId":I
    .end local v20    # "extraString":Ljava/lang/String;
    .end local v25    # "uri":Landroid/net/Uri;
    .end local v26    # "split":[Ljava/lang/String;
    .local v4, "phoneId":I
    .local v5, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v7, "extraString":Ljava/lang/String;
    .local v11, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "uri":Landroid/net/Uri;
    .restart local v13    # "split":[Ljava/lang/String;
    :pswitch_5
    move v15, v4

    move-object/from16 v20, v7

    move-object v10, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move v12, v0

    move-object v11, v5

    .line 375
    .end local v4    # "phoneId":I
    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v7    # "extraString":Ljava/lang/String;
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "split":[Ljava/lang/String;
    .restart local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v11, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v15    # "phoneId":I
    .restart local v20    # "extraString":Ljava/lang/String;
    .restart local v25    # "uri":Landroid/net/Uri;
    .restart local v26    # "split":[Ljava/lang/String;
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 374
    const-string v1, "N_SIP_URI | Operation for uri: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v13, v0

    .line 379
    .local v13, "mc":Landroid/database/MatrixCursor;
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    const/16 v19, 0x1

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {v14, v0}, Lcom/sec/internal/ims/options/CapabilityProvider;->getImsUriListFromQuery(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 380
    .local v7, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    if-eqz v7, :cond_2c

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    move-object/from16 v29, v7

    goto/16 :goto_1f

    .line 386
    :cond_1f
    :try_start_11
    iget-object v0, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    .line 387
    invoke-virtual {v11}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_OFFLINE_RCS_USER:I

    .line 386
    invoke-interface {v0, v7, v1, v2, v15}, Lcom/sec/ims/options/ICapabilityService;->getCapabilitiesWithFeatureByUriList(Ljava/util/List;III)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_11} :catch_e

    .line 388
    .local v0, "capexList":[Lcom/sec/ims/options/Capabilities;
    if-nez v0, :cond_20

    .line 389
    :try_start_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N_SIP_URI: Capabilities not found for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_12} :catch_c

    .line 390
    return-object v13

    .line 480
    .end local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :catch_c
    move-exception v0

    move-object/from16 v29, v7

    goto/16 :goto_1e

    .line 392
    .restart local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :cond_20
    :try_start_13
    array-length v6, v0

    move v5, v12

    :goto_17
    if-ge v5, v6, :cond_2b

    aget-object v1, v0, v5

    move-object v4, v1

    .line 393
    .local v4, "capex":Lcom/sec/ims/options/Capabilities;
    if-nez v4, :cond_21

    .line 394
    move-object/from16 v22, v0

    move/from16 v23, v5

    move/from16 v24, v6

    move-object/from16 v29, v7

    goto/16 :goto_1d

    .line 396
    :cond_21
    sget-object v1, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->FEATURE_TAG_PROJECTION:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 397
    invoke-static/range {p2 .. p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 396
    invoke-interface {v1, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_13} :catch_e

    if-eqz v1, :cond_23

    .line 399
    :try_start_14
    const-string v1, "N_SIP_URI: return feature tags."

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getFeatureTag()[Ljava/lang/String;

    move-result-object v1

    .line 402
    .local v1, "tags":[Ljava/lang/String;
    array-length v2, v1

    if-lez v2, :cond_22

    .line 403
    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_14} :catch_c

    .line 405
    .end local v1    # "tags":[Ljava/lang/String;
    :cond_22
    move-object/from16 v22, v0

    move/from16 v23, v5

    move/from16 v24, v6

    move-object/from16 v29, v7

    goto/16 :goto_1d

    .line 406
    :cond_23
    const/4 v2, 0x0

    .line 407
    .local v2, "rowId":I
    :try_start_15
    const-string v1, "N_SIP_URI: return service info."

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->hasNoRcsFeatures()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 414
    const/4 v1, 0x0

    move-object v3, v1

    .local v1, "additionalInfo":Ljava/lang/String;
    goto :goto_18

    .line 416
    .end local v1    # "additionalInfo":Ljava/lang/String;
    :cond_24
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getExpired()Z

    move-result v1

    .line 417
    .local v1, "isExpired":Z
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v3

    .line 419
    .local v3, "isAvailable":Z
    if-eqz v3, :cond_26

    .line 420
    if-eqz v1, :cond_25

    .line 421
    move-object/from16 v21, v9

    move-object/from16 v3, v21

    .local v21, "additionalInfo":Ljava/lang/String;
    goto :goto_18

    .line 423
    .end local v21    # "additionalInfo":Ljava/lang/String;
    :cond_25
    move-object/from16 v21, v17

    move-object/from16 v3, v21

    .restart local v21    # "additionalInfo":Ljava/lang/String;
    goto :goto_18

    .line 426
    .end local v21    # "additionalInfo":Ljava/lang/String;
    :cond_26
    move-object/from16 v1, v18

    move-object v3, v1

    .line 429
    .end local v1    # "isExpired":Z
    .local v3, "additionalInfo":Ljava/lang/String;
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "N_SIP_URI: RCS additionalInfo = "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 431
    add-int/lit8 v12, v2, 0x1

    .end local v2    # "rowId":I
    .local v12, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    invoke-virtual {v4, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_15} :catch_e

    if-nez v1, :cond_28

    :try_start_16
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    .line 432
    invoke-virtual {v4, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_16} :catch_c

    if-eqz v1, :cond_27

    goto :goto_19

    :cond_27
    const/16 v22, 0x0

    goto :goto_1a

    :cond_28
    :goto_19
    move/from16 v22, v19

    .line 433
    :goto_1a
    :try_start_17
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v23

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v24

    .line 434
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v27
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_17} :catch_e

    .line 431
    move-object/from16 v1, p0

    move-object/from16 v28, v3

    .end local v3    # "additionalInfo":Ljava/lang/String;
    .local v28, "additionalInfo":Ljava/lang/String;
    move/from16 v3, v22

    move-object/from16 v22, v0

    move-object v0, v4

    .end local v4    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    .local v22, "capexList":[Lcom/sec/ims/options/Capabilities;
    move-object/from16 v4, v23

    move/from16 v23, v5

    move-object/from16 v5, v24

    move/from16 v24, v6

    move-object/from16 v6, v28

    move-object/from16 v29, v7

    .end local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v29, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v7, v27

    :try_start_18
    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createImRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 435
    add-int/lit8 v27, v12, 0x1

    .end local v12    # "rowId":I
    .local v27, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-nez v1, :cond_2a

    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    .line 436
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_1b

    :cond_29
    const/4 v3, 0x0

    goto :goto_1c

    :cond_2a
    :goto_1b
    move/from16 v3, v19

    .line 437
    :goto_1c
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 438
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 435
    move-object/from16 v1, p0

    move v2, v12

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 439
    add-int/lit8 v12, v27, 0x1

    .end local v27    # "rowId":I
    .restart local v12    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    .line 440
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 441
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 442
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 439
    move-object/from16 v1, p0

    move/from16 v2, v27

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtHttpRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 443
    add-int/lit8 v7, v12, 0x1

    .end local v12    # "rowId":I
    .local v7, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_STANDALONE_MSG:I

    .line 444
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 445
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 446
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v27

    .line 443
    move-object/from16 v1, p0

    move v2, v12

    move-object/from16 v6, v28

    move v12, v7

    .end local v7    # "rowId":I
    .restart local v12    # "rowId":I
    move-object/from16 v7, v27

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSlmRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 447
    add-int/lit8 v7, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v7    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    .line 448
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 449
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 447
    invoke-virtual {v14, v12, v1, v2}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeolocationPushRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 450
    add-int/lit8 v2, v7, 0x1

    .end local v7    # "rowId":I
    .restart local v2    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    .line 451
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 452
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 450
    invoke-virtual {v14, v7, v1, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeoPushViaSMSRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 453
    add-int/lit8 v12, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v12    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    .line 454
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 455
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 456
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 453
    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtSfGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 457
    add-int/lit8 v2, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v2    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_INTEGRATED_MSG:I

    .line 458
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 459
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 457
    invoke-virtual {v14, v12, v1, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->createIntegratedMessageRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 460
    add-int/lit8 v12, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v12    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_STICKER:I

    .line 461
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 462
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 460
    move-object/from16 v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createStickerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 463
    add-int/lit8 v27, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v27    # "rowId":I
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_CALL_COMPOSER:J

    .line 464
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 465
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 463
    move-object/from16 v1, p0

    move v2, v12

    move-object/from16 v6, v28

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createCallComposerRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 466
    add-int/lit8 v12, v27, 0x1

    .end local v27    # "rowId":I
    .restart local v12    # "rowId":I
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_MAP:J

    .line 467
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 468
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 466
    move-object/from16 v1, p0

    move/from16 v2, v27

    move-object/from16 v6, v28

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSharedMapRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 469
    add-int/lit8 v27, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v27    # "rowId":I
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_SHARED_SKETCH:J

    .line 470
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 471
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 469
    move-object/from16 v1, p0

    move v2, v12

    move-object/from16 v6, v28

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSharedSketchRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 472
    add-int/lit8 v12, v27, 0x1

    .end local v27    # "rowId":I
    .restart local v12    # "rowId":I
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_ENRICHED_POST_CALL:J

    .line 473
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 474
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 472
    move-object/from16 v1, p0

    move/from16 v2, v27

    move-object/from16 v6, v28

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createPostCallRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 475
    add-int/lit8 v27, v12, 0x1

    .end local v12    # "rowId":I
    .restart local v27    # "rowId":I
    sget-wide v1, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    .line 476
    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 477
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 475
    move-object/from16 v1, p0

    move v2, v12

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createPublicMsgRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_18} :catch_d

    .line 392
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v27    # "rowId":I
    .end local v28    # "additionalInfo":Ljava/lang/String;
    :goto_1d
    add-int/lit8 v5, v23, 0x1

    move-object/from16 v0, v22

    move/from16 v6, v24

    move-object/from16 v7, v29

    const/4 v12, 0x0

    goto/16 :goto_17

    .line 480
    .end local v22    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :catch_d
    move-exception v0

    goto :goto_1e

    .line 392
    .end local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v0, "capexList":[Lcom/sec/ims/options/Capabilities;
    .local v7, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :cond_2b
    move-object/from16 v22, v0

    move-object/from16 v29, v7

    .line 484
    .end local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    .end local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    nop

    .line 486
    return-object v13

    .line 480
    .end local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :catch_e
    move-exception v0

    move-object/from16 v29, v7

    .line 481
    .end local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :goto_1e
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 482
    invoke-virtual {v13}, Landroid/database/MatrixCursor;->close()V

    .line 483
    const/4 v1, 0x0

    return-object v1

    .line 380
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :cond_2c
    move-object/from16 v29, v7

    .line 381
    .end local v7    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :goto_1f
    const-string v0, "N_SIP_URI: no valid uri to request"

    invoke-static {v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    return-object v13

    .line 294
    .end local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v15    # "phoneId":I
    .end local v20    # "extraString":Ljava/lang/String;
    .end local v25    # "uri":Landroid/net/Uri;
    .end local v26    # "split":[Ljava/lang/String;
    .end local v29    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v4, "phoneId":I
    .restart local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .local v7, "extraString":Ljava/lang/String;
    .local v11, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v12, "uri":Landroid/net/Uri;
    .local v13, "split":[Ljava/lang/String;
    :pswitch_6
    move v15, v4

    move-object/from16 v20, v7

    move/from16 v19, v10

    move-object v10, v11

    move-object/from16 v25, v12

    move-object/from16 v26, v13

    move-object v11, v5

    .line 295
    .end local v4    # "phoneId":I
    .end local v5    # "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .end local v7    # "extraString":Ljava/lang/String;
    .end local v12    # "uri":Landroid/net/Uri;
    .end local v13    # "split":[Ljava/lang/String;
    .restart local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v11, "refreshType":Lcom/sec/ims/options/CapabilityRefreshType;
    .restart local v15    # "phoneId":I
    .restart local v20    # "extraString":Ljava/lang/String;
    .restart local v25    # "uri":Landroid/net/Uri;
    .restart local v26    # "split":[Ljava/lang/String;
    invoke-virtual/range {v25 .. v25}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 294
    const-string v1, "N_LOOKUP_URI_ID | Operation for uri: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    add-int/lit8 v0, v16, -0x1

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/lang/String;

    .line 298
    .local v12, "contactId":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v16, -0x2

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 301
    .local v13, "lookupId":Ljava/lang/String;
    new-instance v0, Landroid/database/MatrixCursor;

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityProvider$Projections;->SERVICE_PROJECTION:[Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v7, v0

    .line 306
    .local v7, "mc":Landroid/database/MatrixCursor;
    :try_start_19
    iget-object v0, v14, Lcom/sec/internal/ims/options/CapabilityProvider;->mService:Lcom/sec/ims/options/ICapabilityService;

    .line 307
    invoke-virtual {v11}, Lcom/sec/ims/options/CapabilityRefreshType;->ordinal()I

    move-result v1

    .line 306
    invoke-interface {v0, v12, v1, v15}, Lcom/sec/ims/options/ICapabilityService;->getCapabilitiesByContactId(Ljava/lang/String;II)[Lcom/sec/ims/options/Capabilities;

    move-result-object v0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_19} :catch_13

    .line 308
    .local v0, "capexList":[Lcom/sec/ims/options/Capabilities;
    if-nez v0, :cond_2d

    .line 309
    :try_start_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N_LOOKUP_URI_ID: Capabilities not found for contactId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_1a} :catch_f

    .line 311
    return-object v7

    .line 366
    .end local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :catch_f
    move-exception v0

    move-object v9, v7

    move-object/from16 v27, v10

    goto/16 :goto_26

    .line 314
    .restart local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :cond_2d
    const/4 v1, 0x0

    .line 316
    .local v1, "rowId":I
    :try_start_1b
    array-length v6, v0

    move v2, v1

    const/4 v5, 0x0

    .end local v1    # "rowId":I
    .restart local v2    # "rowId":I
    :goto_20
    if-ge v5, v6, :cond_34

    aget-object v1, v0, v5

    move-object v4, v1

    .line 318
    .local v4, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getExpired()Z

    move-result v1

    move/from16 v22, v1

    .line 319
    .local v22, "isExpired":Z
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->isAvailable()Z

    move-result v1

    move/from16 v23, v1

    .line 321
    .local v23, "isAvailable":Z
    if-eqz v23, :cond_2f

    .line 322
    if-eqz v22, :cond_2e

    .line 323
    move-object v1, v9

    move-object/from16 v24, v1

    .local v1, "additionalInfo":Ljava/lang/String;
    goto :goto_21

    .line 325
    .end local v1    # "additionalInfo":Ljava/lang/String;
    :cond_2e
    move-object/from16 v1, v17

    move-object/from16 v24, v1

    .restart local v1    # "additionalInfo":Ljava/lang/String;
    goto :goto_21

    .line 328
    .end local v1    # "additionalInfo":Ljava/lang/String;
    :cond_2f
    move-object/from16 v1, v18

    move-object/from16 v24, v1

    .line 331
    .local v24, "additionalInfo":Ljava/lang/String;
    :goto_21
    add-int/lit8 v27, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v27    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_CPM:I

    invoke-virtual {v4, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1b} :catch_13

    if-nez v1, :cond_31

    :try_start_1c
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_CHAT_SIMPLE_IM:I

    .line 332
    invoke-virtual {v4, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_1c} :catch_f

    if-eqz v1, :cond_30

    goto :goto_22

    :cond_30
    const/4 v3, 0x0

    goto :goto_23

    :cond_31
    :goto_22
    move/from16 v3, v19

    .line 333
    :goto_23
    :try_start_1d
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v29

    .line 334
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v30
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_1d} :catch_13

    .line 331
    move-object/from16 v1, p0

    move-object/from16 p1, v0

    move-object v0, v4

    .end local v4    # "capex":Lcom/sec/ims/options/Capabilities;
    .local v0, "capex":Lcom/sec/ims/options/Capabilities;
    .local p1, "capexList":[Lcom/sec/ims/options/Capabilities;
    move-object/from16 v4, v28

    move/from16 v28, v5

    move-object/from16 v5, v29

    move/from16 v29, v6

    move-object/from16 v6, v24

    move-object/from16 v31, v9

    move-object v9, v7

    .end local v7    # "mc":Landroid/database/MatrixCursor;
    .local v9, "mc":Landroid/database/MatrixCursor;
    move-object/from16 v7, v30

    :try_start_1e
    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createImRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 335
    add-int/lit8 v30, v27, 0x1

    .end local v27    # "rowId":I
    .local v30, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT:I

    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_1e} :catch_12

    if-nez v1, :cond_33

    :try_start_1f
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_STORE:I

    .line 336
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_1f} :catch_10

    if-eqz v1, :cond_32

    goto :goto_24

    :cond_32
    const/4 v3, 0x0

    goto :goto_25

    .line 366
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v22    # "isExpired":Z
    .end local v23    # "isAvailable":Z
    .end local v24    # "additionalInfo":Ljava/lang/String;
    .end local v30    # "rowId":I
    .end local p1    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :catch_10
    move-exception v0

    move-object/from16 v27, v10

    goto/16 :goto_26

    .line 336
    .restart local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .restart local v22    # "isExpired":Z
    .restart local v23    # "isAvailable":Z
    .restart local v24    # "additionalInfo":Ljava/lang/String;
    .restart local v30    # "rowId":I
    .restart local p1    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :cond_33
    :goto_24
    move/from16 v3, v19

    .line 337
    :goto_25
    :try_start_20
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 338
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 335
    move-object/from16 v1, p0

    move/from16 v2, v27

    move-object/from16 v6, v24

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 339
    add-int/lit8 v27, v30, 0x1

    .end local v30    # "rowId":I
    .restart local v27    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_FT_HTTP:I

    .line 340
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 341
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 343
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 339
    move-object/from16 v1, p0

    move/from16 v2, v30

    move-object/from16 v6, v24

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtHttpRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 344
    add-int/lit8 v7, v27, 0x1

    .end local v27    # "rowId":I
    .local v7, "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_STANDALONE_MSG:I

    .line 345
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 346
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 347
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v30
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_20} :catch_12

    .line 344
    move-object/from16 v1, p0

    move/from16 v2, v27

    move-object/from16 v6, v24

    move-object/from16 v27, v10

    move v10, v7

    .end local v7    # "rowId":I
    .local v10, "rowId":I
    .local v27, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v7, v30

    :try_start_21
    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createSlmRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 348
    add-int/lit8 v7, v10, 0x1

    .end local v10    # "rowId":I
    .restart local v7    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEOLOCATION_PUSH:I

    .line 349
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 350
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    .line 348
    invoke-virtual {v14, v10, v1, v2}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeolocationPushRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 351
    add-int/lit8 v2, v7, 0x1

    .end local v7    # "rowId":I
    .restart local v2    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_GEO_VIA_SMS:I

    .line 352
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 353
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 351
    invoke-virtual {v14, v7, v1, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->createGeoPushViaSMSRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 354
    add-int/lit8 v10, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v10    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    .line 355
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    .line 356
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 357
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 354
    move-object/from16 v1, p0

    move-object/from16 v6, v24

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createFtSfGroupChatRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 358
    add-int/lit8 v2, v10, 0x1

    .end local v10    # "rowId":I
    .restart local v2    # "rowId":I
    sget v1, Lcom/sec/ims/options/Capabilities;->FEATURE_INTEGRATED_MSG:I

    .line 359
    invoke-virtual {v0, v1}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v1

    .line 360
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 358
    invoke-virtual {v14, v10, v1, v3}, Lcom/sec/internal/ims/options/CapabilityProvider;->createIntegratedMessageRow(IZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 361
    add-int/lit8 v10, v2, 0x1

    .end local v2    # "rowId":I
    .restart local v10    # "rowId":I
    sget-wide v3, Lcom/sec/ims/options/Capabilities;->FEATURE_PUBLIC_MSG:J

    .line 362
    invoke-virtual {v0, v3, v4}, Lcom/sec/ims/options/Capabilities;->hasFeature(J)Z

    move-result v3

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 363
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    .line 364
    invoke-virtual {v0}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v7

    .line 361
    move-object/from16 v1, p0

    move-object/from16 v6, v24

    invoke-direct/range {v1 .. v7}, Lcom/sec/internal/ims/options/CapabilityProvider;->createPublicMsgRow(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_21} :catch_11

    .line 316
    .end local v0    # "capex":Lcom/sec/ims/options/Capabilities;
    .end local v22    # "isExpired":Z
    .end local v23    # "isAvailable":Z
    add-int/lit8 v5, v28, 0x1

    move-object/from16 v0, p1

    move-object v7, v9

    move v2, v10

    move-object/from16 v10, v27

    move/from16 v6, v29

    move-object/from16 v9, v31

    goto/16 :goto_20

    .line 366
    .end local v10    # "rowId":I
    .end local v24    # "additionalInfo":Ljava/lang/String;
    .end local p1    # "capexList":[Lcom/sec/ims/options/Capabilities;
    :catch_11
    move-exception v0

    goto :goto_26

    .end local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v10, "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_12
    move-exception v0

    move-object/from16 v27, v10

    .end local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_26

    .line 316
    .end local v9    # "mc":Landroid/database/MatrixCursor;
    .end local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "capexList":[Lcom/sec/ims/options/Capabilities;
    .restart local v2    # "rowId":I
    .local v7, "mc":Landroid/database/MatrixCursor;
    .restart local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_34
    move-object/from16 p1, v0

    move-object v9, v7

    move-object/from16 v27, v10

    .line 370
    .end local v0    # "capexList":[Lcom/sec/ims/options/Capabilities;
    .end local v2    # "rowId":I
    .end local v7    # "mc":Landroid/database/MatrixCursor;
    .end local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v9    # "mc":Landroid/database/MatrixCursor;
    .restart local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    goto :goto_27

    .line 366
    .end local v9    # "mc":Landroid/database/MatrixCursor;
    .end local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v7    # "mc":Landroid/database/MatrixCursor;
    .restart local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catch_13
    move-exception v0

    move-object v9, v7

    move-object/from16 v27, v10

    .line 367
    .end local v7    # "mc":Landroid/database/MatrixCursor;
    .end local v10    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v9    # "mc":Landroid/database/MatrixCursor;
    .restart local v27    # "pathList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "N_LOOKUP_URI_ID: no uris exist for lookup, returning empty response: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_27
    return-object v9

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 1181
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 1182
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Operation not supported for uri:"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
