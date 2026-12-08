.class public Lcom/sec/internal/ims/config/ConfigProvider;
.super Landroid/content/ContentProvider;
.source "ConfigProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceProviderExtParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceExtParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadDataOffParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadPluginsParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadMessageStoreParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadChatbotParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadMsisdnParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadClientControlParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadUxParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadPersonalProfileParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadPublicAccountParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadTransportProtoParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadXdmsParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadOtherParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadCpmMessageStoreParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadStandalonMsgParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadImFtParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadPresenceParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadCapDiscoveryParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadAppAuthParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadExtParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadRootAppParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$ReadRootParm;,
        Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.rcs.autoconfigurationprovider"

.field public static final CONFIG_DB_NAME_PREFIX:Ljava/lang/String; = "config_"

.field private static final CONFIG_URI:Ljava/lang/String; = "content://com.samsung.rcs.autoconfigurationprovider/"

.field public static final CONTENT_URI:Landroid/net/Uri;

.field private static final LOG_TAG:Ljava/lang/String; = "ConfigProvider"

.field private static final N_PARAMETER:I = 0x1

.field private static final SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;


# instance fields
.field private mConfigTableMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;",
            ">;"
        }
    .end annotation
.end field

.field private final mEmptyStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

.field private mMatcher:Landroid/content/UriMatcher;

.field private final mStorageMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    const-string v0, "content://com.samsung.rcs.autoconfigurationprovider/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/ConfigProvider;->CONTENT_URI:Landroid/net/Uri;

    .line 63
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/config/ConfigProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    .line 64
    sget-object v0, Lcom/sec/internal/ims/config/ConfigProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 65
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 57
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mStorageMap:Ljava/util/Map;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v0}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mEmptyStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 255
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mConfigTableMap:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/config/ConfigProvider;Landroid/content/Context;I)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/ConfigProvider;
    .param p1, "x1"    # Landroid/content/Context;
    .param p2, "x2"    # I

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->initStorage(Landroid/content/Context;I)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;
    .param p1, "x1"    # Ljava/lang/String;
    .param p2, "x2"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 46
    invoke-static {p0, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->getPublicUserIdAndLboPcscfAddr(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$2600(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Ljava/lang/String;
    .param p1, "x1"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 46
    invoke-static {p0, p1}, Lcom/sec/internal/ims/config/ConfigProvider;->getCapAllowedPrefixes(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method private static getCapAllowedPrefixes(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 7
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "storage"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 664
    const/4 v0, 0x1

    .line 665
    .local v0, "index":I
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 666
    .local v1, "ret":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 668
    .local v2, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 669
    invoke-interface {v1, v2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 670
    add-int/lit8 v0, v0, 0x1

    .line 671
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    goto :goto_0

    .line 673
    :cond_0
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 674
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCapAllowedPrefixes: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ConfigProvider"

    invoke-static {v6, v5}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 675
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_1

    .line 676
    :cond_1
    return-object v1
.end method

.method private static getIdentityByPhoneId(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 955
    const-string v0, "android.permission.READ_PHONE_STATE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 957
    const/4 v0, 0x0

    return-object v0

    .line 959
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;

    invoke-direct {v0, p0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;-><init>(Landroid/content/Context;I)V

    .line 960
    .local v0, "telephony":Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->getIdentityByPhoneId(I)Ljava/lang/String;

    move-result-object v1

    .line 961
    .local v1, "identity":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/sec/internal/ims/config/adapters/TelephonyAdapter;->cleanup()V

    .line 962
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "phoneId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " identity:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ConfigProvider"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    return-object v1
.end method

.method private static getPublicUserIdAndLboPcscfAddr(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 8
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "storage"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 529
    const-string v0, ""

    .line 530
    .local v0, "midpath":Ljava/lang/String;
    const-string/jumbo v1, "root/application/0/public_user_identity_list/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 531
    const-string/jumbo v1, "root/application/0/lbo_p-cscf_address/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 533
    :cond_0
    const-string/jumbo v1, "root/application/0/3gpp_ims/public_user_identity_list/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 534
    const-string/jumbo v1, "root/application/0/3gpp_ims/lbo_p-cscf_address/"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 535
    :cond_1
    const-string v0, "/node/"

    goto :goto_1

    .line 532
    :cond_2
    :goto_0
    const-string v0, "/"

    .line 537
    :cond_3
    :goto_1
    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 538
    .local v2, "index":I
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 539
    .local v3, "ret":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 540
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    goto :goto_2

    .line 541
    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    :goto_2
    nop

    .line 543
    .local v4, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_3
    if-eqz v4, :cond_6

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6

    .line 544
    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 545
    add-int/lit8 v2, v2, 0x1

    .line 546
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 547
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    goto :goto_4

    .line 548
    :cond_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    :goto_4
    move-object v4, v5

    goto :goto_3

    .line 550
    :cond_6
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 551
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 552
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getPublicUserIdAndLboPcscfAddr: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 552
    const-string v7, "ConfigProvider"

    invoke-static {v7, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_5

    .line 556
    :cond_7
    return-object v3
.end method

.method private getStorageByUri(Landroid/net/Uri;)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .line 967
    invoke-static {p1}, Lcom/sec/internal/ims/config/ImsUtil;->getSimSlotFromUri(Landroid/net/Uri;)I

    move-result v0

    .line 969
    .local v0, "slotId":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/config/ConfigProvider;->initStorage(Landroid/content/Context;I)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    move-result-object v1

    return-object v1
.end method

.method private initConfigTable()V
    .locals 26

    .line 266
    move-object/from16 v0, p0

    new-instance v1, Lcom/sec/internal/ims/config/ConfigProvider$ReadRootParm;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadRootParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 267
    .local v1, "rootParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v3, "version"

    invoke-direct {v0, v3, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 268
    const-string/jumbo v3, "validity"

    invoke-direct {v0, v3, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 269
    const-string/jumbo v3, "token"

    invoke-direct {v0, v3, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 271
    new-instance v3, Lcom/sec/internal/ims/config/ConfigProvider$ReadRootAppParm;

    invoke-direct {v3, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadRootAppParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 272
    .local v3, "rootAppParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v4, "home_network_domain_name"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 273
    const-string/jumbo v4, "private_user_identity"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 274
    const-string/jumbo v4, "public_user_identity"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 275
    const-string v4, "address"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 276
    const-string v4, "addresstype"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 277
    const-string v4, "keep_alive_enabled"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 279
    new-instance v4, Lcom/sec/internal/ims/config/ConfigProvider$ReadExtParm;

    invoke-direct {v4, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadExtParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 280
    .local v4, "extParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v5, "maxsizeimageshare"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 281
    const-string v5, "maxtimevideoshare"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 282
    const-string/jumbo v5, "q-value"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 283
    const-string v5, "inturlfmt"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 284
    const-string v5, "naturlfmt"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 285
    const-string/jumbo v5, "rcsVolteSingleRegistration"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 286
    const-string v5, "endUserConfReqId"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 287
    const-string/jumbo v5, "uuid_Value"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 289
    new-instance v5, Lcom/sec/internal/ims/config/ConfigProvider$ReadAppAuthParm;

    invoke-direct {v5, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadAppAuthParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 290
    .local v5, "appAuthParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v6, "UserName"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 291
    const-string v6, "UserPwd"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 292
    const-string/jumbo v6, "realm"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 294
    new-instance v6, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceParm;

    invoke-direct {v6, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 295
    .local v6, "serviceParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v7, "SupportedRCSVersions"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 296
    const-string v7, "SupportedRCSProfileVersions"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 297
    const-string/jumbo v7, "rcsDisabledState"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 298
    const-string/jumbo v8, "presencePrfl"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 299
    const-string v8, "ChatAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 300
    const-string v8, "GroupChatAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 301
    const-string v8, "ftAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 302
    const-string/jumbo v8, "standaloneMsgAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 303
    const-string v8, "geolocPullAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 304
    const-string v8, "geolocPushAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 305
    const-string/jumbo v8, "vsAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 306
    const-string v8, "isAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 307
    const-string/jumbo v8, "rcsIPVoiceCallAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 308
    const-string/jumbo v8, "rcsIPVideoCallAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 309
    const-string v8, "IR94VideoAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 310
    const-string v8, "allowRCSExtensions"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 311
    const-string v8, "composerAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 312
    const-string/jumbo v8, "sharedMapAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 313
    const-string/jumbo v8, "sharedSketchAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 314
    const-string/jumbo v8, "postCallAuth"

    invoke-direct {v0, v8, v6}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 316
    new-instance v8, Lcom/sec/internal/ims/config/ConfigProvider$ReadDataOffParm;

    invoke-direct {v8, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadDataOffParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 317
    .local v8, "dataOffParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v9, "rcsMessagingDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 318
    const-string v9, "fileTransferDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 319
    const-string/jumbo v9, "smsoIPDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 320
    const-string v9, "mmsDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 321
    const-string v9, "contentShareDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 322
    const-string/jumbo v9, "preAndPostCallDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 323
    const-string/jumbo v9, "volteDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 324
    const-string v9, "IPVideoCallDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 325
    const-string/jumbo v9, "provisioningDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 326
    const-string/jumbo v9, "syncDataOff"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 328
    new-instance v9, Lcom/sec/internal/ims/config/ConfigProvider$ReadCapDiscoveryParm;

    invoke-direct {v9, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadCapDiscoveryParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 329
    .local v9, "capdiscoveryParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v10, "disableInitialAddressBookScan"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 330
    const-string/jumbo v10, "pollingperiod"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 331
    const-string/jumbo v10, "pollingrate"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 332
    const-string/jumbo v10, "pollingrateperiod"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 333
    const-string v10, "capinfoexpiry"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 334
    const-string v10, "nonRCScapInfoExpiry"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 335
    const-string v10, "defaultdisc"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 336
    const-string v10, "capDiscCommonStack"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 337
    const-string v10, "maxentriesinlist"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 338
    const-string v10, "capdiscoveryallowedprefixes"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 339
    const-string v10, "msgcapvalidity"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 340
    const-string v10, "lastseenactive"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 342
    new-instance v10, Lcom/sec/internal/ims/config/ConfigProvider$ReadPresenceParm;

    invoke-direct {v10, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadPresenceParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 343
    .local v10, "presenceParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v11, "PublishTimer"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 344
    const-string/jumbo v11, "source-throttlepublish"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 345
    const-string v11, "max-number-ofsubscriptions-inpresence-list"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 346
    const-string v11, "RLS-URI"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 347
    const-string v11, "locinfomaxvalidtime"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 348
    const-string v11, "client-obj-datalimit"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 350
    new-instance v11, Lcom/sec/internal/ims/config/ConfigProvider$ReadImFtParm;

    invoke-direct {v11, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadImFtParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 351
    .local v11, "imftParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v12, "imMsgTech"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 352
    const-string v12, "imcapalwayson"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 353
    const-string v12, "imWarnSF"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 354
    const-string v12, "GroupChatFullStandFwd"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 355
    const-string v12, "GroupChatOnlyFStandFwd"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 356
    const-string/jumbo v12, "smsfallbackauth"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 357
    const-string v12, "imCapNonRCS"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 358
    const-string v12, "imwarniw"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 359
    const-string v12, "autaccept"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 360
    const-string v12, "imsessionstart"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 361
    const-string v12, "autacceptgroupchat"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 362
    const-string v12, "firstMessageInvite"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 363
    const-string v12, "TimerIdle"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 364
    const-string v12, "maxConcurrentSession"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 365
    const-string v12, "multiMediaChat"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 366
    const-string v12, "MaxSize"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 367
    const-string v13, "maxsize1to1"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 368
    const-string v13, "maxsize1tom"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 369
    const-string v13, "ftWarnSize"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 370
    const-string v13, "MaxSizeFileTr"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 371
    const-string v13, "MaxSizeFileTrIncoming"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 372
    const-string v13, "ftThumb"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 373
    const-string v13, "ftStAndFwEnabled"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 374
    const-string v13, "ftCapalwaysON"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 375
    const-string v13, "ftautaccept"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 376
    const-string v13, "ftHTTPCSURI"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 377
    const-string v13, "ftHTTPDLURI"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 378
    const-string v13, "ftHTTPCSUser"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 379
    const-string v13, "ftHTTPCSPwd"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 380
    const-string v13, "ftDefaultMech"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 381
    const-string v13, "ftHTTPFallback"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 382
    const-string/jumbo v13, "pres-srv-cap"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 383
    const-string v13, "deferred-msg-func-uri"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 384
    const-string v13, "max_adhoc_group_size"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 385
    const-string v13, "conf-fcty-uri"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 386
    const-string v13, "exploder-uri"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 387
    const-string v13, "mass-fcty-uri"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 388
    const-string v13, "ChatRevokeTimer"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 389
    const-string v13, "ftHTTPftWarnSize"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 390
    const-string v13, "ftHTTPMaxSizeFileTr"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 391
    const-string v13, "ftHTTPMaxSizeFileTrIncoming"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 392
    const-string v13, "max_adhoc_open_group_size"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 393
    const-string v13, "cbftHTTPCSURI"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 394
    const-string v13, "MaxSizeExtraFileTr"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 395
    const-string v13, "ftHTTPExtraCSURI"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 396
    const-string v13, "MaxIMDNAggregation"

    invoke-direct {v0, v13, v11}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 398
    new-instance v13, Lcom/sec/internal/ims/config/ConfigProvider$ReadStandalonMsgParm;

    invoke-direct {v13, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadStandalonMsgParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 399
    .local v13, "standaloneMsgParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v14, "MaxSizeStandalone"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 400
    invoke-direct {v0, v12, v13}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 401
    const-string v12, "SwitchoverSize"

    invoke-direct {v0, v12, v13}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 403
    new-instance v12, Lcom/sec/internal/ims/config/ConfigProvider$ReadCpmMessageStoreParm;

    invoke-direct {v12, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadCpmMessageStoreParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 404
    .local v12, "cpmMessageStoreParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v14, "Url"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 405
    const-string v14, "AuthProt"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 406
    const-string v14, "messagestore/UserName"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 407
    const-string v14, "messagestore/UserPwd"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 408
    const-string v14, "EventRpting"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 409
    const-string v14, "AuthArchive"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 410
    const-string v14, "SyncTimer"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 411
    const-string v14, "DataConnectionSyncTimer"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 412
    const-string v14, "SMSStore"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 413
    const-string v14, "MMSStore"

    invoke-direct {v0, v14, v12}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 415
    new-instance v14, Lcom/sec/internal/ims/config/ConfigProvider$ReadOtherParm;

    invoke-direct {v14, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadOtherParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 416
    .local v14, "otherParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v15, "warnsizeimageshare"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 417
    const-string v15, "extensionsMaxMSRPSize"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 418
    const-string v15, "callComposerTimerIdle"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 422
    new-instance v15, Lcom/sec/internal/ims/config/ConfigProvider$ReadXdmsParm;

    invoke-direct {v15, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadXdmsParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 423
    .local v15, "xdmsParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v2, "xcaprooturi"

    invoke-direct {v0, v2, v15}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 425
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadTransportProtoParm;

    move-object/from16 v16, v1

    const/4 v1, 0x0

    .end local v1    # "rootParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v16, "rootParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadTransportProtoParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    move-object v1, v2

    .line 426
    .local v1, "transportProtoParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v2, "psmedia"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 427
    const-string/jumbo v2, "wifimedia"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 428
    const-string/jumbo v2, "pssignalling"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 429
    const-string/jumbo v2, "wifisignalling"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 430
    const-string/jumbo v2, "psrtmedia"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 431
    const-string/jumbo v2, "pssignallingroaming"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 432
    const-string/jumbo v2, "psmediaroaming"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 433
    const-string/jumbo v2, "psrtmediaroaming"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 434
    const-string/jumbo v2, "wifirtmedia"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 436
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadPublicAccountParm;

    move-object/from16 v17, v1

    const/4 v1, 0x0

    .end local v1    # "transportProtoParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v17, "transportProtoParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadPublicAccountParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 437
    .local v2, "publicAccountParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v1, "publicaccount/Addr"

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 438
    const-string/jumbo v1, "publicaccount/AddrType"

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 440
    new-instance v1, Lcom/sec/internal/ims/config/ConfigProvider$ReadPersonalProfileParm;

    move-object/from16 v18, v2

    const/4 v2, 0x0

    .end local v2    # "publicAccountParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v18, "publicAccountParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadPersonalProfileParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 441
    .local v1, "personalProfileParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v2, "profile/addr"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 442
    const-string/jumbo v2, "profile/addrtype"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 444
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadUxParm;

    move-object/from16 v19, v1

    const/4 v1, 0x0

    .end local v1    # "personalProfileParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v19, "personalProfileParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadUxParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    move-object v1, v2

    .line 445
    .local v1, "uxParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v2, "messagingUX"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 446
    const-string/jumbo v2, "userAliasAuth"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 447
    const-string/jumbo v2, "spamNotificationText"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 448
    const-string/jumbo v2, "tokenLinkNotificationText"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 449
    const-string/jumbo v2, "unavailableEndpointText"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 450
    const-string/jumbo v2, "videoAndEnCallUX"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 451
    const-string v2, "IR51SwitchUx"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 452
    const-string v2, "msgFBDefault"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 453
    const-string v2, "ftFBDefault"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 454
    const-string v2, "callLogsBearerDiffer"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 455
    const-string v2, "allowEnrichedChatbotSearchDefault"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 457
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadClientControlParm;

    move-object/from16 v20, v1

    const/4 v1, 0x0

    .end local v1    # "uxParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v20, "uxParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadClientControlParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    move-object v1, v2

    .line 458
    .local v1, "clientControlParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v2, "reconnectGuardTimer"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 459
    const-string v2, "cfsTrigger"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 460
    const-string v2, "max1toManyRecipients"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 461
    const-string v2, "1toManySelectedTech"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 462
    const-string v2, "displayNotificationSwitch"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 463
    const-string v2, "ftMax1ToManyRecipients"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 464
    const-string/jumbo v2, "serviceAvailabilityInfoExpiry"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 465
    const-string v2, "ftHTTPCapAlwaysOn"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 467
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadMsisdnParm;

    move-object/from16 v21, v1

    const/4 v1, 0x0

    .end local v1    # "clientControlParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v21, "clientControlParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadMsisdnParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 468
    .local v2, "msisdnParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v1, "skip_count"

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 469
    const-string v1, "msgui_display"

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 471
    new-instance v1, Lcom/sec/internal/ims/config/ConfigProvider$ReadChatbotParm;

    move-object/from16 v22, v2

    const/4 v2, 0x0

    .end local v2    # "msisdnParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v22, "msisdnParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadChatbotParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 472
    .local v1, "chatbotParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v2, "ChatbotDirectory"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 473
    const-string v2, "BotinfoFQDNRoot"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 474
    const-string v2, "ChatbotBlacklist"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 475
    const-string v2, "MsgHistorySelectable"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 476
    const-string v2, "SpecificChatbotsList"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 477
    const-string v2, "IdentityInEnrichedSearch"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 478
    const-string v2, "PrivacyDisable"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 479
    const-string v2, "ChatbotMsgTech"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 481
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadMessageStoreParm;

    move-object/from16 v23, v1

    const/4 v1, 0x0

    .end local v1    # "chatbotParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v23, "chatbotParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadMessageStoreParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    move-object v1, v2

    .line 482
    .local v1, "messageStoreParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v2, "MsgStoreUrl"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 483
    const-string v2, "MsgStoreNotifUrl"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 484
    const-string v2, "MsgStoreAuth"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 485
    const-string v2, "MsgStoreUserName"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 486
    const-string v2, "MsgStoreUserPwd"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 488
    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$ReadPluginsParm;

    move-object/from16 v24, v1

    const/4 v1, 0x0

    .end local v1    # "messageStoreParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v24, "messageStoreParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v2, v1}, Lcom/sec/internal/ims/config/ConfigProvider$ReadPluginsParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 489
    .local v2, "pluginsParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string v1, "catalogURI"

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 491
    new-instance v1, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceExtParm;

    move-object/from16 v25, v2

    const/4 v2, 0x0

    .end local v2    # "pluginsParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    .local v25, "pluginsParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v1, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceExtParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    .line 492
    .local v1, "serviceExtParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    invoke-direct {v0, v7, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 494
    new-instance v7, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceProviderExtParm;

    invoke-direct {v7, v2}, Lcom/sec/internal/ims/config/ConfigProvider$ReadServiceProviderExtParm;-><init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V

    move-object v2, v7

    .line 495
    .local v2, "serviceProviderExtParm":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    const-string/jumbo v7, "spgUrl"

    invoke-direct {v0, v7, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 496
    const-string/jumbo v7, "params-url"

    invoke-direct {v0, v7, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 497
    const-string v7, "NMS_URL"

    invoke-direct {v0, v7, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 498
    const-string v7, "NC_URL"

    invoke-direct {v0, v7, v2}, Lcom/sec/internal/ims/config/ConfigProvider;->setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V

    .line 499
    return-void
.end method

.method private initStorage(Landroid/content/Context;I)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 214
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mStorageMap:Ljava/util/Map;

    monitor-enter v0

    .line 215
    const/4 v1, 0x1

    .line 217
    .local v1, "found":Z
    :try_start_0
    invoke-static {p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->getIdentityByPhoneId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 219
    .local v2, "identity":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 220
    const-string v3, "ConfigProvider"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "initStorage: phone:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " no identity"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mEmptyStorage:Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    monitor-exit v0

    return-object v3

    .line 225
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "config_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/sec/internal/ims/config/ImsUtil;->hashMD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 227
    .local v3, "hashId":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mStorageMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    .line 229
    .local v4, "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    if-nez v4, :cond_1

    .line 230
    const-string v5, "ConfigProvider"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "initStorage: phone:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " no storage :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 230
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    const/4 v1, 0x0

    goto :goto_0

    .line 233
    :cond_1
    invoke-interface {v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getIdentity()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 234
    const-string v5, "ConfigProvider"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "initStorage: phone:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " different identity :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 234
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    invoke-interface {v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->close()V

    .line 237
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mStorageMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    const/4 v1, 0x0

    .line 241
    :cond_2
    :goto_0
    if-nez v1, :cond_3

    .line 242
    new-instance v5, Lcom/sec/internal/ims/config/adapters/StorageAdapter;

    invoke-direct {v5}, Lcom/sec/internal/ims/config/adapters/StorageAdapter;-><init>()V

    move-object v4, v5

    .line 243
    iget-object v5, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mStorageMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    :cond_3
    invoke-interface {v4}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_4

    .line 247
    const-string v5, "ConfigProvider"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "initStorage: phone:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " open storage :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 247
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-interface {v4, v5, v3, p2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->open(Landroid/content/Context;Ljava/lang/String;I)V

    .line 251
    :cond_4
    monitor-exit v0

    return-object v4

    .line 252
    .end local v1    # "found":Z
    .end local v2    # "identity":Ljava/lang/String;
    .end local v3    # "hashId":Ljava/lang/String;
    .end local v4    # "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private readDataByParam(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 3
    .param p1, "parameter"    # Ljava/lang/String;
    .param p2, "storage"    # Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 502
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 503
    .local v0, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 506
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mConfigTableMap:Ljava/util/Map;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;

    .line 507
    .local v1, "readParam":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    if-eqz v1, :cond_1

    .line 508
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p2}, Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;->readParam(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v0

    .line 510
    :cond_1
    return-object v0

    .line 504
    .end local v1    # "readParam":Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;
    :cond_2
    :goto_0
    return-object v0
.end method

.method private setConfigTable(Ljava/lang/String;Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;)V
    .locals 2
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "readConfigParam"    # Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mConfigTableMap:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 148
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 149
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "delete uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ConfigProvider"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    const-string v1, "^content://com.samsung.rcs.autoconfigurationprovider/[\\.\\w-_/#]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 155
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigProvider;->getStorageByUri(Landroid/net/Uri;)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    move-result-object v1

    .line 157
    .local v1, "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_0

    .line 158
    const-string/jumbo v3, "provider is not ready, return empty!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    const/4 v2, 0x0

    return v2

    .line 162
    :cond_0
    const-string v2, ""

    const-string v3, "content://com.samsung.rcs.autoconfigurationprovider/"

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "#simslot\\d"

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 164
    .local v2, "path_delete":Ljava/lang/String;
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->delete(Ljava/lang/String;)I

    move-result v3

    .line 165
    .local v3, "count":I
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 166
    return v3

    .line 151
    .end local v1    # "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .end local v2    # "path_delete":Ljava/lang/String;
    .end local v3    # "count":I
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not a correct AutoConfigurationProvider Uri"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 2
    .param p1, "uri"    # Landroid/net/Uri;

    .line 171
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 176
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ConfigProvider"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    const-string v1, "^content://com.samsung.rcs.autoconfigurationprovider/[\\.\\w-_/#]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 184
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigProvider;->getStorageByUri(Landroid/net/Uri;)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    move-result-object v1

    .line 186
    .local v1, "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v4, :cond_0

    .line 187
    const-string/jumbo v2, "provider is not ready, return empty!"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    return-object v5

    .line 191
    :cond_0
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 193
    .local v2, "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-virtual {p2}, Landroid/content/ContentValues;->valueSet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 194
    .local v4, "value":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Ljava/lang/String;

    if-eqz v6, :cond_1

    .line 195
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    const-string v8, "content://com.samsung.rcs.autoconfigurationprovider/"

    invoke-virtual {v0, v8, v7}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "#simslot\\d"

    invoke-virtual {v8, v9, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 197
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 195
    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .end local v4    # "value":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Object;>;"
    :cond_1
    goto :goto_0

    .line 201
    :cond_2
    invoke-interface {v1, v2}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->writeAll(Ljava/util/Map;)Z

    .line 202
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 203
    return-object p1

    .line 180
    .end local v1    # "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .end local v2    # "data":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not a correct AutoConfigurationProvider Uri"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public onCreate()Z
    .locals 4

    .line 69
    const-string v0, "ConfigProvider"

    const-string v1, "ConfigProvider was created"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-direct {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->initConfigTable()V

    .line 73
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mMatcher:Landroid/content/UriMatcher;

    .line 75
    iget-object v0, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mMatcher:Landroid/content/UriMatcher;

    const/4 v1, 0x1

    const-string v2, "com.samsung.rcs.autoconfigurationprovider"

    const-string/jumbo v3, "parameter/*"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 77
    invoke-virtual {p0}, Lcom/sec/internal/ims/config/ConfigProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Lcom/sec/internal/ims/config/ConfigProvider$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/config/ConfigProvider$1;-><init>(Lcom/sec/internal/ims/config/ConfigProvider;)V

    sget-object v3, Lcom/sec/internal/ims/config/ConfigProvider;->SIM_STATE_CHANGED_INTENT_FILTER:Landroid/content/IntentFilter;

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 91
    return v1
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 97
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 98
    .local v0, "path":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "query uri:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ConfigProvider"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    const-string v1, "^content://com.samsung.rcs.autoconfigurationprovider/[\\.\\w-_/*#]*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 104
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/ConfigProvider;->getStorageByUri(Landroid/net/Uri;)Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;

    move-result-object v1

    .line 106
    .local v1, "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    invoke-interface {v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->getState()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_0

    .line 107
    const-string/jumbo v3, "provider is not ready, return empty!"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    new-instance v2, Landroid/database/MatrixCursor;

    const-string v3, "NODATA"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 112
    .local v2, "cursor":Landroid/database/MatrixCursor;
    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 115
    return-object v2

    .line 119
    .end local v2    # "cursor":Landroid/database/MatrixCursor;
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/config/ConfigProvider;->mMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v3, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v3

    const-string v5, "#simslot\\d"

    const-string v6, ""

    if-ne v3, v4, :cond_1

    .line 120
    const-string v3, "content://com.samsung.rcs.autoconfigurationprovider/parameter/"

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 121
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 120
    invoke-direct {p0, v3, v1}, Lcom/sec/internal/ims/config/ConfigProvider;->readDataByParam(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v3

    .local v3, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_0

    .line 123
    .end local v3    # "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_1
    const-string v3, "content://com.samsung.rcs.autoconfigurationprovider/"

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 124
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 123
    invoke-interface {v1, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 127
    .restart local v3    # "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_0
    if-nez v3, :cond_2

    .line 128
    const-string v4, "can not find readData from mStorage"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    const/4 v2, 0x0

    return-object v2

    .line 131
    :cond_2
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    .line 132
    .local v2, "columnNames":[Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    new-array v4, v4, [Ljava/lang/String;

    .line 134
    .local v4, "columnValues":[Ljava/lang/String;
    const/4 v5, 0x0

    .line 135
    .local v5, "index":I
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    .line 136
    .local v7, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    aput-object v8, v2, v5

    .line 137
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    aput-object v8, v4, v5

    .line 138
    nop

    .end local v7    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v5, v5, 0x1

    .line 139
    goto :goto_1

    .line 141
    :cond_3
    new-instance v6, Landroid/database/MatrixCursor;

    invoke-direct {v6, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 142
    .local v6, "cursor":Landroid/database/MatrixCursor;
    invoke-virtual {v6, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    .line 143
    return-object v6

    .line 100
    .end local v1    # "storage":Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;
    .end local v2    # "columnNames":[Ljava/lang/String;
    .end local v3    # "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "columnValues":[Ljava/lang/String;
    .end local v5    # "index":I
    .end local v6    # "cursor":Landroid/database/MatrixCursor;
    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not a correct AutoConfigurationProvider Uri"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 209
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 210
    invoke-virtual {p2}, Landroid/content/ContentValues;->size()I

    move-result v0

    return v0
.end method
