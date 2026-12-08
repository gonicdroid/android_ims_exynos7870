.class public Lcom/sec/internal/ims/rcs/RcsPolicyManager;
.super Landroid/os/Handler;
.source "RcsPolicyManager.java"


# static fields
.field private static final EVENT_RCS_ALLOWED_CHANGED:I = 0x9

.field private static final EVENT_RCS_POLICY_CHANGED:I = 0xa

.field private static final EVENT_RCS_ROAMING_PREF:I = 0x8

.field private static final EVT_SIM_READY:I = 0x0

.field private static final EVT_SIM_REFRESH:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String; = "RcsPolicyMgr"

.field private static mRcsStrategy:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/im/strategy/IMnoStrategy;",
            ">;"
        }
    .end annotation
.end field

.field private static sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field protected final mContext:Landroid/content/Context;

.field private mRcsContentObserver:Landroid/database/ContentObserver;

.field private mSimManagers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/SimManager;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 64
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsStrategy:Ljava/util/Map;

    .line 73
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->sUriMatcher:Landroid/content/UriMatcher;

    .line 76
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ROAMING_PREF:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x8

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 78
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ALLOWED_URI:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0x9

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 80
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->addUri(Landroid/content/UriMatcher;Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;I)V

    .line 82
    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "simManagers"    # Ljava/util/List;

    .line 108
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;

    invoke-direct {v0, p0, p0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager$1;-><init>(Lcom/sec/internal/ims/rcs/RcsPolicyManager;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsContentObserver:Landroid/database/ContentObserver;

    .line 109
    iput-object p2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 110
    iput-object p3, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    .line 111
    invoke-direct {p0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->registerSimEvents()V

    .line 112
    invoke-direct {p0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->registerObserver()V

    .line 113
    return-void
.end method

.method static synthetic access$000()Landroid/content/UriMatcher;
    .locals 1

    .line 59
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->sUriMatcher:Landroid/content/UriMatcher;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/rcs/RcsPolicyManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/rcs/RcsPolicyManager;
    .param p1, "x1"    # I

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->onRcsRoamingPrefChanged(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/rcs/RcsPolicyManager;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/rcs/RcsPolicyManager;

    .line 59
    invoke-direct {p0}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->onRCSAllowedChangedbyMDM()V

    return-void
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/rcs/RcsPolicyManager;I)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/rcs/RcsPolicyManager;
    .param p1, "x1"    # I

    .line 59
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->updateRcsStrategy(I)V

    return-void
.end method

.method private checkDualRcsPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z
    .locals 11
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 435
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v0

    .line 436
    .local v0, "curPcscfIp":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "RcsPolicyMgr"

    const-string v3, "checkDualRcsPcscfIp : supportDualRcs()"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 437
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    .line 438
    .local v1, "phoneId":I
    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    if-ne v1, v3, :cond_0

    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_2:I

    goto :goto_0

    :cond_0
    sget v3, Lcom/sec/internal/ims/imsservice/ImsConstants$Phone;->SLOT_1:I

    .line 440
    .local v3, "otherPhoneId":I
    :goto_0
    invoke-static {v3}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v4

    .line 441
    .local v4, "list":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    const/4 v5, 0x0

    if-nez v4, :cond_1

    .line 442
    const-string v6, "RegiterTaskList is empty."

    invoke-static {v2, v3, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 443
    return v5

    .line 445
    :cond_1
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 446
    .local v7, "otherTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v8

    sget-object v9, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    if-ne v8, v9, :cond_2

    .line 447
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v8

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/sec/internal/ims/rcs/util/RcsUtils$UiUtils;->isSameRcsOperator(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 448
    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getUserAgent()Lcom/sec/internal/ims/imsservice/UserAgent;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/UserAgent;->getUaProfile()Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/secims/UaProfile;->getPcscfIp()Ljava/lang/String;

    move-result-object v8

    .line 449
    .local v8, "pcscf":Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "checkDualRcsPcscfIp : REGISTERED, : pcscf: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v3, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 450
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 451
    const-string/jumbo v5, "pcscf is same with curPcscfIp. Skip this pcscf address."

    invoke-static {v2, v3, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 452
    const/4 v2, 0x1

    return v2

    .line 456
    .end local v7    # "otherTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    .end local v8    # "pcscf":Ljava/lang/String;
    :cond_2
    goto :goto_1

    .line 457
    :cond_3
    return v5
.end method

.method public static getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    .locals 2
    .param p0, "phoneId"    # I

    .line 168
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsStrategy:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    return-object v0
.end method

.method private hasIPv4Address(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;)Z
    .locals 10
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 211
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string v2, "hasIPv4Address:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 212
    const/4 v0, 0x0

    .line 213
    .local v0, "mLocalAddress":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    invoke-virtual {p2, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v2

    .line 214
    .local v2, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 215
    const-string v4, "hasIPv4Address: lp is null"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    return v3

    .line 219
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAllAddresses()Ljava/util/List;

    move-result-object v0

    .line 220
    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 221
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    .line 222
    .local v5, "addr":Ljava/net/InetAddress;
    invoke-virtual {v5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    .line 223
    .local v6, "ipaddr":Ljava/lang/String;
    if-eqz v6, :cond_1

    .line 224
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "hasIPv4Address: IP-"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 225
    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 226
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    const-string v4, "hasIPv4Address: local ipv4 addr is exist"

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 227
    const/4 v1, 0x1

    return v1

    .line 230
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v7

    const-string v8, "hasIPv4Address: null"

    invoke-static {v1, v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;ILjava/lang/String;)V

    .line 232
    .end local v5    # "addr":Ljava/net/InetAddress;
    .end local v6    # "ipaddr":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 234
    :cond_3
    const-string v4, "hasIPv4Address: local addr isn\'t exist"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    return v3
.end method

.method private onRCSAllowedChangedbyMDM()V
    .locals 2

    .line 686
    const-string v0, "RcsPolicyMgr"

    const-string v1, "onRCSAllowedChangedbyMDM:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v0

    .line 688
    .local v0, "mRm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->notifyRCSAllowedChangedbyMDM()V

    .line 689
    return-void
.end method

.method private onRcsRoamingPrefChanged(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 677
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "rcs_roaming_pref"

    const/4 v2, 0x2

    invoke-static {v0, p1, v1, v2}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 679
    .local v0, "rcsRoamingPref":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRcsRoamingPrefChanged: now ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RcsPolicyMgr"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 681
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 682
    .local v1, "mRm":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    invoke-virtual {v1, v0, p1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->notifyRomaingSettingsChanged(II)V

    .line 683
    return-void
.end method

.method private registerObserver()V
    .locals 4

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ROAMING_PREF:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 117
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsContentObserver:Landroid/database/ContentObserver;

    .line 116
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->RCS_ALLOWED_URI:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 119
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsContentObserver:Landroid/database/ContentObserver;

    .line 118
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 120
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->IMS_GLOBAL:Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;

    .line 121
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings$SettingsItem;->getUri()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsContentObserver:Landroid/database/ContentObserver;

    .line 120
    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 122
    return-void
.end method

.method private registerSimEvents()V
    .locals 4

    .line 150
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 151
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "registerForSimEvents: phoneId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RcsPolicyMgr"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v2, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimReady(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 153
    const/4 v2, 0x3

    invoke-virtual {v1, p0, v2, v3}, Lcom/sec/internal/ims/imsservice/SimManager;->registerForSimRefresh(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 154
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    goto :goto_0

    .line 155
    :cond_0
    return-void
.end method

.method private updateRcsStrategy(I)V
    .locals 4
    .param p1, "phoneId"    # I

    .line 140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateRcsStrategy "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RcsPolicyMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 142
    .local v0, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-nez v0, :cond_0

    .line 143
    return-void

    .line 145
    :cond_0
    invoke-interface {v0}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v2}, Lcom/sec/internal/ims/im/strategy/MnoStrategyCreator;->makeInstance(Lcom/sec/internal/ims/util/Mno;ILandroid/content/Context;)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    .line 146
    .local v1, "strategy":Lcom/sec/internal/ims/im/strategy/IMnoStrategy;
    sget-object v2, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsStrategy:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    return-void
.end method


# virtual methods
.method public changeRcsIfacename(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/PdnController;Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "pdnController"    # Lcom/sec/internal/ims/imsservice/PdnController;
    .param p3, "pcscf"    # Ljava/lang/String;

    .line 571
    const-string v0, "RcsPolicyMgr"

    const/4 v1, 0x0

    .line 572
    .local v1, "mLocalAddress":Ljava/util/List;, "Ljava/util/List<Ljava/net/InetAddress;>;"
    const/4 v2, 0x0

    .line 574
    .local v2, "ret":Ljava/lang/String;
    :try_start_0
    invoke-static {p3}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 575
    invoke-virtual {p2, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getLinkProperties(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;

    move-result-object v3

    .line 576
    .local v3, "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    if-nez v3, :cond_0

    .line 577
    const-string v4, "changeIfacename: LinkPropertiesWrapper null"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    return-object v2

    .line 580
    :cond_0
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;->getAllAddresses()Ljava/util/List;

    move-result-object v4

    move-object v1, v4

    .line 582
    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 583
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    .line 584
    .local v5, "addr":Ljava/net/InetAddress;
    invoke-virtual {v5}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 585
    invoke-static {v5}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v6

    .line 586
    .local v6, "netiface":Ljava/net/NetworkInterface;
    if-eqz v6, :cond_1

    .line 587
    invoke-virtual {v6}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    .line 588
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "register: Change iface = "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    return-object v2

    .line 592
    .end local v5    # "addr":Ljava/net/InetAddress;
    .end local v6    # "netiface":Ljava/net/NetworkInterface;
    :cond_1
    goto :goto_0

    .line 594
    .end local v3    # "lp":Lcom/sec/internal/ims/util/os/LinkPropertiesWrapper;
    :cond_2
    goto :goto_1

    .line 595
    :cond_3
    const-string v3, "changeIfacename: ipv4 addr isn\'t exist in pcscf"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    .line 599
    :goto_1
    goto :goto_2

    .line 597
    :catch_0
    move-exception v3

    .line 598
    .local v3, "e":Ljava/net/SocketException;
    invoke-virtual {v3}, Ljava/net/SocketException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    .end local v3    # "e":Ljava/net/SocketException;
    :goto_2
    invoke-virtual {p2, p1}, Lcom/sec/internal/ims/imsservice/PdnController;->getInterfaceName(Lcom/sec/internal/ims/imsservice/PdnController$PdnEventListener;)Ljava/lang/String;

    move-result-object v2

    .line 601
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "register: changeIfacename : no change - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    return-object v2
.end method

.method public configureRcs(Lcom/sec/ims/settings/ImsProfile;ZI)Landroid/os/Bundle;
    .locals 17
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "requestregi"    # Z
    .param p3, "phoneId"    # I

    .line 487
    move-object/from16 v0, p0

    move/from16 v1, p3

    const-string v2, "RcsPolicyMgr"

    const-string v3, "configureRCS:"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 488
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 489
    .local v3, "bundle":Landroid/os/Bundle;
    iget-object v4, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/ISimManager;

    .line 490
    .local v4, "sm":Lcom/sec/internal/ims/imsservice/ISimManager;
    if-eqz v4, :cond_9

    iget-object v5, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v5, v1}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isRegAllowed(Landroid/content/Context;I)Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_3

    .line 494
    :cond_0
    const/4 v5, 0x0

    if-nez p2, :cond_3

    .line 495
    iget-object v6, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v6, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    .line 496
    .local v6, "rcsAs":Ljava/lang/String;
    const-string v7, "jibe"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsOnly(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 498
    const-string v7, ""

    .line 499
    .local v7, "suspenduser":Ljava/lang/String;
    iget-object v8, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v8, v5, v1}, Lcom/sec/internal/ims/imsservice/ImsConstants$SystemSettings;->getRcsUserSetting(Landroid/content/Context;II)I

    move-result v5

    if-nez v5, :cond_1

    .line 501
    const-string/jumbo v7, "soft"

    .line 502
    const-string v5, "IMS deregister : RCS off from user"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    :cond_1
    const-string/jumbo v2, "suspenduser"

    invoke-virtual {v3, v2, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    .end local v7    # "suspenduser":Ljava/lang/String;
    :cond_2
    return-object v3

    .line 509
    .end local v6    # "rcsAs":Ljava/lang/String;
    :cond_3
    iget-object v6, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 510
    const-string/jumbo v7, "rcs_ft_chunk_size"

    invoke-static {v6, v1, v7, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v6

    .line 511
    .local v6, "ftchunksize":I
    iget-object v7, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 512
    const-string/jumbo v8, "rcs_ish_chunk_size"

    invoke-static {v7, v1, v8, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v7

    .line 513
    .local v7, "ishchunksize":I
    iget-object v8, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 514
    const-string v9, "msrp_cema"

    invoke-static {v8, v1, v9, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v8

    .line 515
    .local v8, "isMsrpCema":Z
    iget-object v9, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    const/4 v10, 0x1

    .line 516
    const-string v11, "conf_subscribe_enabled"

    invoke-static {v9, v1, v11, v10}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v9

    .line 517
    .local v9, "isConfSubscribeEnabled":Z
    iget-object v10, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 518
    const-string/jumbo v11, "pager_mode_size_limit"

    invoke-static {v10, v1, v11, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getInt(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v10

    .line 519
    .local v10, "pagerModeLimit":I
    iget-object v11, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 520
    const-string v12, "aggr_imdn_supported"

    invoke-static {v11, v1, v12, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v11

    .line 522
    .local v11, "isAggrImdnSupported":Z
    const-string v12, ""

    .line 523
    .local v12, "confUri":Ljava/lang/String;
    iget-object v13, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 524
    const-string v14, "conf-fcty-uri"

    invoke-static {v14, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    .line 523
    invoke-static {v13, v14}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readImsUriParam(Landroid/content/Context;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    .line 526
    .local v13, "imsUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v13, :cond_4

    .line 527
    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v12

    .line 530
    :cond_4
    const-string v14, ""

    .line 531
    .local v14, "downloadsPath":Ljava/lang/String;
    iget-object v15, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-virtual {v15, v5}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 532
    .local v5, "fileDir":Ljava/io/File;
    if-eqz v5, :cond_5

    .line 533
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    .line 534
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x16

    if-gt v2, v15, :cond_6

    .line 535
    const-string v2, "emulated/([0-9]+)/"

    const-string v15, "emulated/legacy/"

    invoke-virtual {v14, v2, v15}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    goto :goto_0

    .line 539
    :cond_5
    const-string v15, "failed to configure external files directory."

    invoke-static {v2, v15}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    :cond_6
    :goto_0
    const-string v2, ""

    .line 543
    .local v2, "exploderUri":Ljava/lang/String;
    invoke-interface {v4}, Lcom/sec/internal/ims/imsservice/ISimManager;->getSimMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v15

    move-object/from16 v16, v2

    .end local v2    # "exploderUri":Ljava/lang/String;
    .local v16, "exploderUri":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v15, v2, :cond_7

    .line 544
    iget-object v2, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 545
    const-string v15, "mass-fcty-uri"

    invoke-static {v15, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    .line 544
    invoke-static {v2, v15}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readImsUriParam(Landroid/content/Context;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .end local v13    # "imsUri":Lcom/sec/ims/util/ImsUri;
    .local v2, "imsUri":Lcom/sec/ims/util/ImsUri;
    goto :goto_1

    .line 547
    .end local v2    # "imsUri":Lcom/sec/ims/util/ImsUri;
    .restart local v13    # "imsUri":Lcom/sec/ims/util/ImsUri;
    :cond_7
    iget-object v2, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 548
    const-string v15, "exploder-uri"

    invoke-static {v15, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    .line 547
    invoke-static {v2, v15}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readImsUriParam(Landroid/content/Context;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 550
    .end local v13    # "imsUri":Lcom/sec/ims/util/ImsUri;
    .restart local v2    # "imsUri":Lcom/sec/ims/util/ImsUri;
    :goto_1
    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v13

    const-string/jumbo v15, "sip:foo@bar"

    invoke-virtual {v15, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    .line 551
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v13

    .end local v16    # "exploderUri":Ljava/lang/String;
    .local v13, "exploderUri":Ljava/lang/String;
    goto :goto_2

    .line 554
    .end local v13    # "exploderUri":Ljava/lang/String;
    .restart local v16    # "exploderUri":Ljava/lang/String;
    :cond_8
    move-object/from16 v13, v16

    .end local v16    # "exploderUri":Ljava/lang/String;
    .restart local v13    # "exploderUri":Ljava/lang/String;
    :goto_2
    iget-object v15, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 555
    const-string v0, "msrp_discard_port"

    move-object/from16 v16, v2

    const/4 v2, 0x0

    .end local v2    # "imsUri":Lcom/sec/ims/util/ImsUri;
    .local v16, "imsUri":Lcom/sec/ims/util/ImsUri;
    invoke-static {v15, v1, v0, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 557
    .local v0, "useMsrpDiscardPort":Z
    const-string v2, "ftchunksize"

    invoke-virtual {v3, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 558
    const-string v2, "ishchunksize"

    invoke-virtual {v3, v2, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 559
    const-string/jumbo v2, "pagerModeLimit"

    invoke-virtual {v3, v2, v10}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 560
    const-string v2, "isMsrpCema"

    invoke-virtual {v3, v2, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 561
    const-string v2, "isConfSubscribeEnabled"

    invoke-virtual {v3, v2, v9}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 562
    const-string v2, "isAggrImdnSupported"

    invoke-virtual {v3, v2, v11}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 563
    const-string/jumbo v2, "useMsrpDiscardPort"

    invoke-virtual {v3, v2, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 564
    const-string v2, "confUri"

    invoke-virtual {v3, v2, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    const-string v2, "exploderUri"

    invoke-virtual {v3, v2, v13}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 566
    const-string v2, "downloadsPath"

    invoke-virtual {v3, v2, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 567
    return-object v3

    .line 491
    .end local v0    # "useMsrpDiscardPort":Z
    .end local v5    # "fileDir":Ljava/io/File;
    .end local v6    # "ftchunksize":I
    .end local v7    # "ishchunksize":I
    .end local v8    # "isMsrpCema":Z
    .end local v9    # "isConfSubscribeEnabled":Z
    .end local v10    # "pagerModeLimit":I
    .end local v11    # "isAggrImdnSupported":Z
    .end local v12    # "confUri":Ljava/lang/String;
    .end local v13    # "exploderUri":Ljava/lang/String;
    .end local v14    # "downloadsPath":Ljava/lang/String;
    .end local v16    # "imsUri":Lcom/sec/ims/util/ImsUri;
    :cond_9
    :goto_3
    return-object v3
.end method

.method public doRcsConfig(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "rtl"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    .line 705
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string v2, "doRcsConfig:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 706
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 707
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->isWaitAutoconfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 708
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "doRcsConfig for task : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 709
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsTryReason(I)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    if-ne v1, v2, :cond_0

    .line 710
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_REGI:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 712
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v3, v1, p2}, Lcom/sec/internal/ims/config/ConfigModule;->triggerAutoConfig(ZILcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;)Z

    .line 713
    const/4 v1, 0x1

    return v1

    .line 715
    :cond_1
    return v3
.end method

.method public getRcsConfigForUserAgent(Lcom/sec/ims/settings/ImsProfile;Lcom/sec/internal/ims/util/Mno;IILcom/sec/internal/ims/imsservice/RcsRegistration$Builder;)Landroid/os/Bundle;
    .locals 21
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "mno"    # Lcom/sec/internal/ims/util/Mno;
    .param p3, "pdn"    # I
    .param p4, "phoneId"    # I
    .param p5, "rcsRegistrationBuilder"    # Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    .line 606
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 608
    .local v5, "bundle":Landroid/os/Bundle;
    const-string v6, ""

    .line 609
    .local v6, "password":Ljava/lang/String;
    const-string v7, ""

    .line 610
    .local v7, "realm":Ljava/lang/String;
    const-string v8, ""

    .line 611
    .local v8, "msrpTransType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getTransportName()Ljava/lang/String;

    move-result-object v9

    .line 612
    .local v9, "transport":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getRcsProfile()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getImMsgTech(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 613
    .local v10, "imMsgTech":Ljava/lang/String;
    const/4 v11, 0x0

    .line 614
    .local v11, "useKeepAlive":Z
    iget-object v12, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v12, v4}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v12

    .line 616
    .local v12, "rcsAs":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    const-string v14, "jibe"

    const-string v15, "RcsPolicyMgr"

    if-eqz v13, :cond_2

    .line 617
    iget-object v13, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 618
    move-object/from16 v16, v6

    .end local v6    # "password":Ljava/lang/String;
    .local v16, "password":Ljava/lang/String;
    const-string v6, "UserPwd"

    invoke-static {v6, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v7

    .end local v7    # "realm":Ljava/lang/String;
    .local v17, "realm":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v7

    .line 617
    invoke-static {v13, v6, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 619
    .end local v16    # "password":Ljava/lang/String;
    .restart local v6    # "password":Ljava/lang/String;
    move-object/from16 v7, p5

    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;->setPassword(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/RcsRegistration$Builder;

    .line 620
    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_0

    const-string/jumbo v13, "sec"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 621
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v13}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->decryptParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 623
    :cond_1
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getRcsConfigForUserAgent: Rcs Config password="

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v15, v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    .line 626
    .end local v17    # "realm":Ljava/lang/String;
    .restart local v7    # "realm":Ljava/lang/String;
    :cond_2
    move-object/from16 v16, v6

    move-object/from16 v17, v7

    .end local v6    # "password":Ljava/lang/String;
    .end local v7    # "realm":Ljava/lang/String;
    .restart local v16    # "password":Ljava/lang/String;
    .restart local v17    # "realm":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->getPassword()Ljava/lang/String;

    move-result-object v6

    .line 627
    .end local v16    # "password":Ljava/lang/String;
    .restart local v6    # "password":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getRcsConfigForUserAgent: profile password="

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v15, v4, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 630
    :goto_0
    sget-object v7, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    const-string/jumbo v13, "realm"

    if-eq v2, v7, :cond_3

    .line 632
    iget-object v7, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 633
    move-object/from16 v16, v8

    .end local v8    # "msrpTransType":Ljava/lang/String;
    .local v16, "msrpTransType":Ljava/lang/String;
    invoke-static {v13, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v18, v9

    .end local v9    # "transport":Ljava/lang/String;
    .local v18, "transport":Ljava/lang/String;
    const/4 v9, 0x0

    .line 632
    invoke-static {v7, v8, v9}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .end local v17    # "realm":Ljava/lang/String;
    .restart local v7    # "realm":Ljava/lang/String;
    goto :goto_1

    .line 630
    .end local v7    # "realm":Ljava/lang/String;
    .end local v16    # "msrpTransType":Ljava/lang/String;
    .end local v18    # "transport":Ljava/lang/String;
    .restart local v8    # "msrpTransType":Ljava/lang/String;
    .restart local v9    # "transport":Ljava/lang/String;
    .restart local v17    # "realm":Ljava/lang/String;
    :cond_3
    move-object/from16 v16, v8

    move-object/from16 v18, v9

    .end local v8    # "msrpTransType":Ljava/lang/String;
    .end local v9    # "transport":Ljava/lang/String;
    .restart local v16    # "msrpTransType":Ljava/lang/String;
    .restart local v18    # "transport":Ljava/lang/String;
    move-object/from16 v7, v17

    .line 636
    .end local v17    # "realm":Ljava/lang/String;
    .restart local v7    # "realm":Ljava/lang/String;
    :goto_1
    const/4 v8, 0x1

    if-ne v3, v8, :cond_4

    .line 637
    iget-object v9, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 638
    const-string/jumbo v14, "wifimedia"

    invoke-static {v14, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    .line 637
    const-string v8, "MSRPoTLS"

    invoke-static {v9, v14, v8}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v9, v8

    move-object/from16 v19, v10

    move/from16 v20, v11

    .end local v16    # "msrpTransType":Ljava/lang/String;
    .restart local v8    # "msrpTransType":Ljava/lang/String;
    goto :goto_2

    .line 640
    .end local v8    # "msrpTransType":Ljava/lang/String;
    .restart local v16    # "msrpTransType":Ljava/lang/String;
    :cond_4
    iget-object v8, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 641
    const-string/jumbo v9, "phone"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/telephony/TelephonyManager;

    .line 642
    .local v8, "tm":Landroid/telephony/TelephonyManager;
    iget-object v9, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 643
    move-object/from16 v19, v10

    .end local v10    # "imMsgTech":Ljava/lang/String;
    .local v19, "imMsgTech":Ljava/lang/String;
    const-string/jumbo v10, "psmedia"

    invoke-static {v10, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 642
    move/from16 v20, v11

    .end local v11    # "useKeepAlive":Z
    .local v20, "useKeepAlive":Z
    const-string v11, "MSRP"

    invoke-static {v9, v10, v11}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 644
    .end local v16    # "msrpTransType":Ljava/lang/String;
    .local v9, "msrpTransType":Ljava/lang/String;
    move-object v10, v9

    .line 645
    .local v10, "rcsTransportPsMedia":Ljava/lang/String;
    iget-object v11, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v11, v4, v1}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 646
    invoke-virtual {v8}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5

    .line 647
    iget-object v11, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 648
    const-string/jumbo v14, "psmediaroaming"

    invoke-static {v14, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    .line 647
    invoke-static {v11, v14, v10}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 652
    .end local v8    # "tm":Landroid/telephony/TelephonyManager;
    .end local v10    # "rcsTransportPsMedia":Ljava/lang/String;
    :cond_5
    :goto_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "msrpTransType=("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ")"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v15, v4, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 653
    invoke-static/range {p1 .. p1}, Lcom/sec/ims/settings/ImsProfile;->hasVolteService(Lcom/sec/ims/settings/ImsProfile;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 654
    invoke-virtual {v0, v3, v1, v4}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsTransport(ILcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v8

    .line 655
    .end local v18    # "transport":Ljava/lang/String;
    .local v8, "transport":Ljava/lang/String;
    iget-object v10, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 656
    const-string v11, "keep_alive_enabled"

    invoke-static {v11, v4}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x1

    invoke-static {v14}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    .line 655
    invoke-static {v10, v11, v14}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readBoolParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    .end local v20    # "useKeepAlive":Z
    .restart local v11    # "useKeepAlive":Z
    goto :goto_3

    .line 653
    .end local v8    # "transport":Ljava/lang/String;
    .end local v11    # "useKeepAlive":Z
    .restart local v18    # "transport":Ljava/lang/String;
    .restart local v20    # "useKeepAlive":Z
    :cond_6
    move-object/from16 v8, v18

    move/from16 v11, v20

    .line 659
    .end local v18    # "transport":Ljava/lang/String;
    .end local v20    # "useKeepAlive":Z
    .restart local v8    # "transport":Ljava/lang/String;
    .restart local v11    # "useKeepAlive":Z
    :goto_3
    iget-object v10, v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    const/4 v14, 0x0

    invoke-static {v10, v4, v14}, Lcom/sec/internal/ims/config/ImsUtil;->getAutoconfigSourceWithFeature(Landroid/content/Context;II)I

    move-result v10

    .line 661
    .local v10, "autoConfigSource":I
    if-nez v10, :cond_7

    sget-object v14, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v2, v14, :cond_7

    .line 662
    const-string v14, "CMCC DM OP."

    invoke-static {v15, v4, v14}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 663
    const-string v14, "CPM"

    .end local v19    # "imMsgTech":Ljava/lang/String;
    .local v14, "imMsgTech":Ljava/lang/String;
    goto :goto_4

    .line 666
    .end local v14    # "imMsgTech":Ljava/lang/String;
    .restart local v19    # "imMsgTech":Ljava/lang/String;
    :cond_7
    move-object/from16 v14, v19

    .end local v19    # "imMsgTech":Ljava/lang/String;
    .restart local v14    # "imMsgTech":Ljava/lang/String;
    :goto_4
    const-string/jumbo v15, "password"

    invoke-virtual {v5, v15, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 667
    invoke-virtual {v5, v13, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    const-string v13, "msrpTransType"

    invoke-virtual {v5, v13, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 669
    const-string/jumbo v13, "transport"

    invoke-virtual {v5, v13, v8}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    const-string v13, "imMsgTech"

    invoke-virtual {v5, v13, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    const-string/jumbo v13, "useKeepAlive"

    invoke-virtual {v5, v13, v11}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 673
    return-object v5
.end method

.method public getRcsHomeNetworkDomain(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
    .locals 8
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 378
    const-string v0, "RcsPolicyMgr"

    const-string v1, "getRcsPublicUserIdentity:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 379
    const-string v0, ""

    .line 380
    .local v0, "domain":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 382
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v2

    .line 384
    .local v2, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    iget-object v3, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v3, p2}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    .line 386
    .local v3, "rcsAs":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->ATT:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_0

    const-string v4, "jibe"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    sget-object v4, Lcom/sec/internal/ims/util/Mno;->RJIL:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v4, :cond_2

    :cond_1
    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 387
    .local v4, "bIgnoreAcs":Z
    :goto_0
    if-nez v4, :cond_3

    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/config/ConfigModule;->isValidAcsVersion(I)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 388
    iget-object v5, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 389
    const-string v6, "home_network_domain_name"

    invoke-static {v6, p2}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    .line 388
    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 391
    :cond_3
    return-object v0
.end method

.method public getRcsNetworkUriType(Lcom/sec/internal/ims/imsservice/RegisterTask;)Lcom/sec/ims/util/ImsUri$UriType;
    .locals 4
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 428
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 429
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getRemoteUriType()Ljava/lang/String;

    move-result-object v1

    .line 430
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/ims/settings/ImsProfile;->getNeedAutoconfig()Z

    move-result v2

    .line 431
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    .line 428
    invoke-static {v0, v1, v2, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getNetworkUriType(Landroid/content/Context;Ljava/lang/String;ZI)Lcom/sec/ims/util/ImsUri$UriType;

    move-result-object v0

    return-object v0
.end method

.method public getRcsPcscfAddress(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
    .locals 10
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 277
    const-string v0, "RcsPolicyMgr"

    const-string v1, "getRcsPcscfAddress:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 278
    iget-object v1, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 279
    const-string v2, "address"

    invoke-static {v2, p2}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 278
    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 281
    .local v1, "lboPcscfAddress":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 282
    const-string v4, "addresstype"

    invoke-static {v4, p2}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 281
    invoke-static {v2, v4, v3}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    .local v2, "ipType":Ljava/lang/String;
    if-eqz v1, :cond_6

    .line 286
    const/16 v3, 0x3a

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 287
    .local v3, "pos":I
    const-string v4, "ipv4"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    const-string v6, " port="

    const-string v7, "getPcscfAddresses: LBO-PCSCF="

    if-nez v4, :cond_0

    const-string v4, "IP Address"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_0
    if-lez v3, :cond_1

    .line 288
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 289
    .local v4, "port":I
    invoke-virtual {p1, v4}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 290
    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 291
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 293
    .end local v4    # "port":I
    goto/16 :goto_0

    :cond_1
    const-string v4, "ipv6"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 294
    const/16 v4, 0x5b

    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 295
    .local v4, "bracketstart":I
    const/16 v5, 0x5d

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 296
    .local v5, "bracketend":I
    const-string v8, "]:"

    invoke-virtual {v1, v8}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v8

    .line 297
    .local v8, "bracketendport":I
    if-lez v8, :cond_2

    .line 298
    add-int/lit8 v9, v8, 0x2

    .line 299
    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 298
    invoke-virtual {p1, v9}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 301
    :cond_2
    if-nez v4, :cond_3

    if-lez v5, :cond_3

    .line 302
    add-int/lit8 v9, v4, 0x1

    invoke-virtual {v1, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 304
    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getSipPort()I

    move-result v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 304
    invoke-static {v0, p2, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 306
    .end local v4    # "bracketstart":I
    .end local v5    # "bracketend":I
    .end local v8    # "bracketendport":I
    :cond_4
    goto :goto_0

    :cond_5
    const-string v4, "FQDN"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    if-lez v3, :cond_4

    .line 307
    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 308
    .local v4, "port":I
    invoke-virtual {p1, v4}, Lcom/sec/ims/settings/ImsProfile;->setSipPort(I)V

    .line 309
    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 310
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    invoke-virtual {p1}, Lcom/sec/ims/settings/ImsProfile;->getSipPort()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 310
    invoke-static {v0, p2, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 314
    .end local v3    # "pos":I
    .end local v4    # "port":I
    :cond_6
    :goto_0
    return-object v1
.end method

.method public getRcsPrivateUserIdentity(Ljava/lang/String;Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
    .locals 5
    .param p1, "impi"    # Ljava/lang/String;
    .param p2, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p3, "phoneId"    # I

    .line 352
    const-string v0, "RcsPolicyMgr"

    const-string v1, "getRcsPrivateUserIdentity:"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 353
    invoke-virtual {p2}, Lcom/sec/ims/settings/ImsProfile;->getMnoName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/util/Mno;->fromName(Ljava/lang/String;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    .line 355
    .local v1, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 356
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 357
    return-object p1

    .line 361
    :cond_0
    const-string v2, "RCS only"

    invoke-static {v0, p3, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 362
    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 363
    const-string/jumbo v3, "private_user_identity"

    invoke-static {v3, p3}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    .line 362
    invoke-static {v2, v3, v4}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 364
    .local v2, "rcsConfigImpi":Ljava/lang/String;
    if-eqz v2, :cond_1

    .line 365
    move-object p1, v2

    .line 366
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "impi: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, p3, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 369
    .end local v2    # "rcsConfigImpi":Ljava/lang/String;
    :cond_1
    return-object p1
.end method

.method public getRcsPublicUserIdentity(Lcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
    .locals 2
    .param p1, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p2, "phoneId"    # I

    .line 373
    const-string v0, "RcsPolicyMgr"

    const-string v1, "getRcsPublicUserIdentity:"

    invoke-static {v0, p2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 374
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->getImpu(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRcsTransport(ILcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;
    .locals 10
    .param p1, "pdn"    # I
    .param p2, "profile"    # Lcom/sec/ims/settings/ImsProfile;
    .param p3, "phoneId"    # I

    .line 239
    const-string v0, "RcsPolicyMgr"

    const-string v1, "getRcsTransport:"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 241
    const-string v0, "SIPoUDP"

    const-string v1, "SIPoTLS"

    const/4 v2, 0x1

    if-eq p1, v2, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v3, p3}, Lcom/sec/internal/ims/config/ImsUtil;->isDdsSimSlot(Landroid/content/Context;I)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 245
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 246
    const-string/jumbo v4, "phone"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 247
    .local v3, "tm":Landroid/telephony/TelephonyManager;
    iget-object v4, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 248
    const-string/jumbo v5, "pssignalling"

    invoke-static {v5, p3}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 247
    invoke-static {v4, v5, v0}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 249
    .local v4, "transport":Ljava/lang/String;
    move-object v5, v4

    .line 251
    .local v5, "rcsTransportPs":Ljava/lang/String;
    invoke-static {p3}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v6

    .line 252
    .local v6, "mno":Lcom/sec/internal/ims/util/Mno;
    iget-object v7, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v7, p3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v7

    .line 254
    .local v7, "rcsAs":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {v8, p3, p2}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfileWithFeature(Landroid/content/Context;ILcom/sec/ims/settings/ImsProfile;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 255
    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v8

    if-eqz v8, :cond_2

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->SPRINT:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_2

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->VZW:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_2

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->TCE:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_2

    sget-object v8, Lcom/sec/internal/ims/util/Mno;->ROGERS:Lcom/sec/internal/ims/util/Mno;

    if-eq v6, v8, :cond_2

    .line 258
    const-string v8, "jibe"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    .line 259
    iget-object v8, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 260
    const-string/jumbo v9, "pssignallingroaming"

    invoke-static {v9, p3}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    .line 259
    invoke-static {v8, v9, v5}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 242
    .end local v3    # "tm":Landroid/telephony/TelephonyManager;
    .end local v4    # "transport":Ljava/lang/String;
    .end local v5    # "rcsTransportPs":Ljava/lang/String;
    .end local v6    # "mno":Lcom/sec/internal/ims/util/Mno;
    .end local v7    # "rcsAs":Ljava/lang/String;
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 243
    const-string/jumbo v4, "wifisignalling"

    invoke-static {v4, p3}, Lcom/sec/internal/ims/config/ImsUtil;->getPathWithPhoneId(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 242
    invoke-static {v3, v4, v1}, Lcom/sec/internal/ims/config/RcsConfigurationHelper;->readStringParam(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 264
    .restart local v4    # "transport":Ljava/lang/String;
    :cond_2
    :goto_1
    const/4 v3, -0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const v6, -0x582df354

    const/4 v7, 0x2

    if-eq v5, v6, :cond_6

    const v6, -0x582df23a

    if-eq v5, v6, :cond_5

    const v1, -0x582def74

    if-eq v5, v1, :cond_4

    :cond_3
    goto :goto_2

    :cond_4
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_3

    :cond_5
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v7

    goto :goto_3

    :cond_6
    const-string v0, "SIPoTCP"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v2

    goto :goto_3

    :goto_2
    move v0, v3

    :goto_3
    if-eqz v0, :cond_9

    if-eq v0, v2, :cond_8

    if-eq v0, v7, :cond_7

    .line 273
    invoke-virtual {p2}, Lcom/sec/ims/settings/ImsProfile;->getTransportName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 270
    :cond_7
    const-string/jumbo v0, "tls"

    return-object v0

    .line 268
    :cond_8
    const-string/jumbo v0, "tcp"

    return-object v0

    .line 266
    :cond_9
    const-string/jumbo v0, "udp"

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RcsPolicyMgr"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "could not match any message type:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 130
    :cond_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 131
    .local v0, "ar":Lcom/sec/internal/ims/util/AsyncResult;
    iget-object v1, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->updateRcsStrategy(I)V

    .line 132
    nop

    .line 137
    .end local v0    # "ar":Lcom/sec/internal/ims/util/AsyncResult;
    :goto_0
    return-void
.end method

.method public initRcsStrategy()V
    .locals 7

    .line 158
    sget-object v0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsStrategy:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 159
    iget-object v0, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mSimManagers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 160
    .local v1, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    if-eqz v1, :cond_0

    .line 161
    sget-object v2, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mRcsStrategy:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;

    iget-object v5, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    .line 162
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v6

    invoke-direct {v4, v5, v6}, Lcom/sec/internal/ims/im/strategy/DefaultRCSMnoStrategy;-><init>(Landroid/content/Context;I)V

    .line 161
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .end local v1    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    :cond_0
    goto :goto_0

    .line 165
    :cond_1
    return-void
.end method

.method public isRcsRoamingPref(Lcom/sec/internal/ims/imsservice/RegisterTask;Z)Z
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "isRoaming"    # Z

    .line 395
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string v2, "getRcsPublicUserIdentity:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 396
    const/4 v0, 0x1

    .line 397
    .local v0, "roamPref":I
    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    const-string/jumbo v4, "rcs_roaming_pref"

    const/4 v5, 0x2

    invoke-static {v2, v3, v4, v5}, Lcom/sec/ims/settings/UserConfiguration;->getUserConfig(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v0

    .line 400
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v2

    .line 401
    .local v2, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/config/ImsUtil;->hasVolteService(Lcom/sec/ims/settings/ImsProfile;I)Z

    move-result v3

    if-nez v3, :cond_0

    .line 402
    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v3

    if-eqz v3, :cond_0

    if-eqz p2, :cond_0

    .line 403
    if-nez v0, :cond_0

    .line 404
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    const-string v4, "not allowed as per RCS preference"

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 405
    const/4 v1, 0x0

    return v1

    .line 409
    :cond_0
    const/4 v1, 0x1

    return v1
.end method

.method public isReadyToDualRCSRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z
    .locals 12
    .param p1, "Task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 461
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getAllSimManagers()Ljava/util/List;

    move-result-object v0

    .line 462
    .local v0, "simamanger":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/SimManager;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    const-string v4, "RcsPolicyMgr"

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/SimManager;

    .line 463
    .local v2, "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/SimManager;->getSimSlotIndex()I

    move-result v5

    .line 464
    .local v5, "simindex":I
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v6

    if-eq v6, v5, :cond_2

    .line 465
    invoke-static {v5}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getInstance(I)Lcom/sec/internal/ims/imsservice/SlotBasedConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/SlotBasedConfig;->getRegistrationTasks()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;

    move-result-object v6

    .line 466
    .local v6, "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    if-nez v6, :cond_0

    .line 467
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v7, "isReadyToDualRCSRegister : true - No Registration on other slot"

    invoke-static {v4, v1, v7}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 469
    return v3

    .line 472
    :cond_0
    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 473
    .local v8, "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    new-array v9, v3, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v10, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->CONFIGURING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v11, 0x0

    aput-object v10, v9, v11

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 474
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isReadyToDualRCSRegister : false - other slot "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 474
    invoke-static {v4, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 476
    return v11

    .line 478
    .end local v8    # "task":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_1

    .line 480
    .end local v2    # "sm":Lcom/sec/internal/ims/imsservice/SimManager;
    .end local v5    # "simindex":I
    .end local v6    # "rtl":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    :cond_2
    goto :goto_0

    .line 482
    :cond_3
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string v2, "isReadyToDualRCSRegister : true"

    invoke-static {v4, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 483
    return v3
.end method

.method public isWaitingRcsDeregister(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;I)Z
    .locals 7
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "rtl"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .param p3, "phoneId"    # I

    .line 195
    const-string v0, "RcsPolicyMgr"

    const-string v1, "isWaitingRcsDeregister:"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 196
    invoke-virtual {p2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 197
    .local v2, "pendingTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    if-ne v2, p1, :cond_0

    .line 198
    goto :goto_0

    .line 200
    :cond_0
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x3

    new-array v4, v4, [Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    sget-object v5, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERED:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v5, v4, v3

    sget-object v3, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->REGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    const/4 v5, 0x1

    aput-object v3, v4, v5

    const/4 v3, 0x2

    sget-object v6, Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;->DEREGISTERING:Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    aput-object v6, v4, v3

    .line 201
    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isOneOf([Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 202
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isWaitingRcsDeregister: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getState()Lcom/sec/internal/ims/imsservice/RegisterTask$RegisterTaskState;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 202
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    return v5

    .line 206
    .end local v2    # "pendingTask":Lcom/sec/internal/ims/imsservice/RegisterTask;
    :cond_1
    goto :goto_0

    .line 207
    :cond_2
    return v3
.end method

.method public pendingRcsRegister(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;I)Z
    .locals 4
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "rtl"    # Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;
    .param p3, "phoneId"    # I

    .line 173
    const-string v0, "RcsPolicyMgr"

    const-string/jumbo v1, "pendingRcsRegister:"

    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/config/ImsUtil;->isRcsEur(Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-ne v1, v3, :cond_1

    .line 175
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 176
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v1

    if-eq p3, v1, :cond_1

    .line 177
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pendingRcsRegister: phoneId : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "  , mDefaultPhoneId : "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getDefaultPhoneId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 177
    invoke-static {v0, p3, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 180
    return v2

    .line 184
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->CMCC:Lcom/sec/internal/ims/util/Mno;

    if-eq v1, v3, :cond_2

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getMno()Lcom/sec/internal/ims/util/Mno;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->isKor()Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 185
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {p0, p1, p2, v1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->isWaitingRcsDeregister(Lcom/sec/internal/ims/imsservice/RegisterTask;Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$RegisterTaskList;I)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 186
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    const-string/jumbo v3, "pendingRcsRegister: isWaitingRcsDeregister"

    invoke-static {v0, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 187
    return v2

    .line 190
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public selectRcsDnsType(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p3, "pcscf"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 318
    .local p2, "dnses":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string/jumbo v2, "selectRcsDnsType:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 319
    const-string v0, ""

    .line 320
    .local v0, "ipver":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v1

    .line 321
    .local v1, "profile":Lcom/sec/ims/settings/ImsProfile;
    iget-object v2, p0, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsServerType(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 323
    .local v2, "rcsAs":Ljava/lang/String;
    invoke-virtual {v1}, Lcom/sec/ims/settings/ImsProfile;->getNeedIpv4Dns()Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "jibe"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 324
    :cond_0
    if-eqz p2, :cond_2

    .line 325
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 326
    .local v4, "dns":Ljava/lang/String;
    invoke-static {v4}, Lcom/sec/internal/ims/config/ImsUtil$Network;->isIPv4Address(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 327
    const-string v0, "IPV4"

    .line 328
    goto :goto_1

    .line 330
    .end local v4    # "dns":Ljava/lang/String;
    :cond_1
    goto :goto_0

    .line 334
    :cond_2
    :goto_1
    return-object v0
.end method

.method public selectRcsTransportType(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .param p2, "defaulttransport"    # Ljava/lang/String;

    .line 338
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string/jumbo v2, "selectRcsTransportType:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 340
    move-object v0, p2

    .line 341
    .local v0, "transport":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 342
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPdnType()I

    move-result v1

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v2

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->getRcsTransport(ILcom/sec/ims/settings/ImsProfile;I)Ljava/lang/String;

    move-result-object v0

    .line 343
    const-string/jumbo v1, "udp-preferred"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 344
    const-string/jumbo v0, "udp"

    .line 346
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 348
    :cond_1
    return-object v0
.end method

.method public tryRcsConfig(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z
    .locals 5
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;

    .line 692
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string/jumbo v2, "tryRcsConfig:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 693
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getConfigModule()Lcom/sec/internal/ims/config/ConfigModule;

    move-result-object v0

    .line 694
    .local v0, "cm":Lcom/sec/internal/ims/config/ConfigModule;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/ConfigModule;->tryAutoconfiguration(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 695
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tryRcsConfig for task : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getProfile()Lcom/sec/ims/settings/ImsProfile;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/settings/ImsProfile;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 696
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/config/ConfigModule;->getAcsTryReason(I)Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->INIT:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    if-ne v1, v2, :cond_0

    .line 697
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v1

    sget-object v2, Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;->FROM_REGI:Lcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigModule;->setAcsTryReason(ILcom/sec/internal/ims/imsservice/RcsHqmAgent$RCSA_ATRE;)V

    .line 699
    :cond_0
    const/4 v1, 0x1

    return v1

    .line 701
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method public updateDualRcsPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;Ljava/util/List;)V
    .locals 6
    .param p1, "task"    # Lcom/sec/internal/ims/imsservice/RegisterTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/imsservice/RegisterTask;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 413
    .local p2, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->isRcsOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 414
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v0

    const-string v1, "RcsPolicyMgr"

    const-string/jumbo v2, "updateDualRcsPcscfIp:"

    invoke-static {v1, v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 415
    const/4 v0, 0x0

    .line 416
    .local v0, "checkDualRcsPcscf":Z
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->getCurrentPcscfIp()Ljava/lang/String;

    move-result-object v2

    .line 417
    .local v2, "curPcscfIp":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/rcs/RcsPolicyManager;->checkDualRcsPcscfIp(Lcom/sec/internal/ims/imsservice/RegisterTask;)Z

    move-result v0

    .line 418
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getPhoneId()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkDualRcsPcscf: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", curPcscfIp: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 419
    if-eqz v0, :cond_0

    .line 420
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->increasePcscfIdx()V

    .line 421
    if-eqz p2, :cond_0

    .line 422
    invoke-virtual {p1}, Lcom/sec/internal/ims/imsservice/RegisterTask;->getGovernor()Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;->updatePcscfIpList(Ljava/util/List;)V

    .line 426
    .end local v0    # "checkDualRcsPcscf":Z
    .end local v2    # "curPcscfIp":Ljava/lang/String;
    :cond_0
    return-void
.end method
