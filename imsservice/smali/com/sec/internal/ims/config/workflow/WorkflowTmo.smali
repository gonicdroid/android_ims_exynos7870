.class public Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
.super Lcom/sec/internal/ims/config/workflow/WorkflowBase;
.source "WorkflowTmo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;,
        Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Store;,
        Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Parse;,
        Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Fetch;,
        Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;
    }
.end annotation


# static fields
.field private static final CONFIG_PARAMS_URI:Landroid/net/Uri;

.field private static final DEVICE_CONFIG:Ljava/lang/String; = "device_config"

.field private static final FT_HTTP_FT_WARN_SIZE:Ljava/lang/String; = "root/application/1/im/ext/fthttpftwarnsize"

.field private static final FT_HTTP_MAX_SIZE_FILE_TR:Ljava/lang/String; = "root/application/1/im/ext/fthttpmaxsizefiletr"

.field private static final FT_HTTP_MAX_SIZE_FILE_TR_INCOMING:Ljava/lang/String; = "root/application/1/im/ext/fthttpmaxsizefiletrincoming"

.field private static final IM_EXT_CHARACTERISTIC_PATH:Ljava/lang/String; = "root/application/1/im/ext/"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_ADHOC_OPEN_GROUP_SIZE:Ljava/lang/String; = "root/application/1/im/ext/max_adhoc_open_group_size"

.field private static final TAG_AUTOCONFIG_HEAD:Ljava/lang/String; = "<RCSConfig>"

.field private static final TAG_AUTOCONFIG_TAIL:Ljava/lang/String; = "</RCSConfig>"

.field private static final TAG_NEW_XML_HEADER:Ljava/lang/String; = "<?xml version=\"1.0\"?>"


# instance fields
.field private isNoInitialData:Z

.field private isObserverRegisted:Z

.field private mConfigurationParamObserver:Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

.field private mConfigurationParams:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    const-class v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    .line 73
    nop

    .line 74
    const-string v0, "content://com.samsung.ims.entitlementconfig.provider/config"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->CONFIG_PARAMS_URI:Landroid/net/Uri;

    .line 73
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "handler"    # Landroid/os/Handler;
    .param p4, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p5, "phoneId"    # I

    .line 89
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/ims/config/workflow/WorkflowBase;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/os/Handler;Lcom/sec/internal/ims/util/Mno;I)V

    .line 68
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isObserverRegisted:Z

    .line 69
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    .line 90
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    invoke-direct {v0, p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParamObserver:Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    .line 91
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->registerContentObserver()V

    .line 92
    return-void
.end method

.method static synthetic access$1000()Landroid/net/Uri;
    .locals 1

    .line 63
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->CONFIG_PARAMS_URI:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParamObserver:Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParams:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p1, "x1"    # Ljava/lang/String;

    .line 63
    iput-object p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParams:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Ljava/util/Map;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p1, "x1"    # Ljava/util/Map;

    .line 63
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->moveHttpParam(Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/String;
    .locals 1

    .line 63
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$902(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/workflow/WorkflowTmo;
    .param p1, "x1"    # Z

    .line 63
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    return p1
.end method

.method private moveHttpParam(Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 226
    .local p1, "parsedXml":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v1, "root/application/1/im/ext/ftMSRPftWarnSize"

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v2, "root/application/1/im/ftWarnSize"

    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v1, "root/application/1/im/ext/ftMSRPMaxSizeFileTr"

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v3, "root/application/1/im/MaxSizeFileTr"

    invoke-virtual {v3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v1, "root/application/1/im/ext/ftMSRPMaxSizeFileTrIncoming"

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v4, "root/application/1/im/MaxSizeFileTrIncoming"

    invoke-virtual {v4, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v1, "root/application/1/im/ext/max_adhoc_closed_group_size"

    invoke-virtual {v1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string/jumbo v5, "root/application/1/im/max_adhoc_group_size"

    invoke-virtual {v5, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "root/application/1/im/ext/fthttpftwarnsize"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "root/application/1/im/ext/fthttpmaxsizefiletr"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v3, "root/application/1/im/ext/fthttpmaxsizefiletrincoming"

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v4, "root/application/1/im/ext/max_adhoc_open_group_size"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {p1, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 236
    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    invoke-interface {p1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    invoke-interface {p1, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    return-void
.end method

.method private registerContentObserver()V
    .locals 2

    .line 290
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isObserverRegisted:Z

    if-nez v0, :cond_0

    .line 291
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ConfigurationParamObserver is registed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParamObserver:Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->registerObserver()V

    .line 293
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isObserverRegisted:Z

    .line 295
    :cond_0
    return-void
.end method

.method private unregisterContentObserver()V
    .locals 2

    .line 298
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isObserverRegisted:Z

    if-eqz v0, :cond_0

    .line 299
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ConfigurationParamObserver is unregisted."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mConfigurationParamObserver:Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;

    invoke-virtual {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$ConfigurationParamObserver;->unregisterObserver()V

    .line 301
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isObserverRegisted:Z

    .line 303
    :cond_0
    return-void
.end method


# virtual methods
.method public checkNetworkConnectivity()Z
    .locals 2

    .line 285
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "checkNetworkConnectivity is false because device config is used"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    const/4 v0, 0x0

    return v0
.end method

.method public cleanup()V
    .locals 2

    .line 307
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cleanup workflow"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    invoke-direct {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->unregisterContentObserver()V

    .line 309
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    .line 310
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mTelephony:Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;

    invoke-interface {v0}, Lcom/sec/internal/ims/config/interfaces/ITelephonyAdapter;->cleanup()V

    .line 311
    return-void
.end method

.method protected getNextWorkflow(I)Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    .locals 1
    .param p1, "type"    # I

    .line 162
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WorkflowTmo message :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 131
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message!!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 126
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "clearStorage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->clearStorage()V

    .line 128
    goto :goto_0

    .line 99
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v2, "forced startAutoConfig"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mStartForce:Z

    .line 103
    :cond_2
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->sIsConfigOngoing:Z

    if-eqz v0, :cond_3

    .line 104
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "AutoConfig:Already started"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    goto :goto_0

    .line 107
    :cond_3
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->sIsConfigOngoing:Z

    .line 108
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion()I

    move-result v0

    .line 109
    .local v0, "oldVersion":I
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AutoConfig:START, oldVersion="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    iget-object v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/PowerController;->lock()V

    .line 111
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->work()V

    .line 112
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion()I

    move-result v2

    .line 113
    .local v2, "newVersion":I
    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "AutoConfig:FINISH, newVersion="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setCompleted(Z)V

    .line 115
    iget v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mLastErrorCodeNonRemote:I

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setLastErrorCode(I)V

    .line 117
    iget-object v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mModuleHandler:Landroid/os/Handler;

    const/4 v3, 0x3

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPhoneId:I

    .line 119
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 118
    invoke-virtual {p0, v3, v0, v2, v4}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    .line 117
    invoke-virtual {v1, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 120
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mStartForce:Z

    .line 121
    iget-object v3, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPowerController:Lcom/sec/internal/ims/config/PowerController;

    invoke-virtual {v3}, Lcom/sec/internal/ims/config/PowerController;->release()V

    .line 122
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->sIsConfigOngoing:Z

    .line 123
    nop

    .line 133
    .end local v0    # "oldVersion":I
    .end local v2    # "newVersion":I
    :goto_0
    return-void
.end method

.method public onBootCompleted()V
    .locals 2

    .line 315
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onBootCompleted"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    if-eqz v0, :cond_0

    .line 317
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    .line 318
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->sendEmptyMessage(I)Z

    .line 320
    :cond_0
    return-void
.end method

.method protected setOpMode(Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;Ljava/util/Map;)V
    .locals 3
    .param p1, "mode"    # Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 251
    .local p2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "new operation mode :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;->$SwitchMap$com$sec$internal$ims$config$workflow$WorkflowBase$OpMode:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 275
    :cond_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion()I

    move-result v0

    sget-object v1, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->DORMANT:Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 276
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setVersionBackup(I)V

    .line 278
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setVersion(I)V

    goto :goto_0

    .line 269
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->clearStorage()V

    .line 270
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setVersion(I)V

    .line 271
    invoke-virtual {p1}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$OpMode;->value()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->setValidity(I)V

    .line 272
    goto :goto_0

    .line 254
    :cond_3
    if-eqz p2, :cond_5

    .line 255
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion()I

    move-result v0

    invoke-virtual {p0, p2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->getVersion(Ljava/util/Map;)I

    move-result v1

    if-lt v0, v1, :cond_4

    .line 257
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "the same or lower version. update the data"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    :cond_4
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->clearStorage()V

    .line 260
    iget-object v0, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    invoke-interface {v0, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    goto :goto_0

    .line 262
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    const-string v1, "null data. remain previous mode & data"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    nop

    .line 281
    :goto_0
    return-void
.end method

.method work()V
    .locals 5

    .line 137
    new-instance v0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo$Initialize;-><init>(Lcom/sec/internal/ims/config/workflow/WorkflowTmo;Lcom/sec/internal/ims/config/workflow/WorkflowTmo$1;)V

    .line 139
    .local v0, "next":Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;
    :goto_0
    if-eqz v0, :cond_1

    .line 141
    :try_start_0
    invoke-interface {v0}, Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;->run()Lcom/sec/internal/ims/config/workflow/WorkflowBase$Workflow;

    move-result-object v1
    :try_end_0
    .catch Lcom/sec/internal/ims/config/exception/NoInitialDataException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, v1

    .line 155
    :goto_1
    goto :goto_0

    .line 149
    :catch_0
    move-exception v1

    .line 150
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 151
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "unknown exception occur:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_0
    const/4 v0, 0x0

    .line 154
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/Exception;
    goto :goto_1

    .line 142
    :catch_1
    move-exception v1

    .line 143
    .local v1, "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    sget-object v2, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NoInitialDataException occur:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "No valid device config params, skip autoconfig"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->addEventLog(Ljava/lang/String;)V

    .line 145
    const v2, 0x13020200

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->mPhoneId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ",NODC"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 146
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/sec/internal/ims/config/workflow/WorkflowTmo;->isNoInitialData:Z

    .line 147
    const/4 v0, 0x0

    .line 148
    invoke-virtual {v1}, Lcom/sec/internal/ims/config/exception/NoInitialDataException;->printStackTrace()V

    .end local v1    # "e":Lcom/sec/internal/ims/config/exception/NoInitialDataException;
    goto :goto_1

    .line 157
    :cond_1
    return-void
.end method
