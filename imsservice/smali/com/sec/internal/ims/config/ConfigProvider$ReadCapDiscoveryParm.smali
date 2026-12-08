.class Lcom/sec/internal/ims/config/ConfigProvider$ReadCapDiscoveryParm;
.super Ljava/lang/Object;
.source "ConfigProvider.java"

# interfaces
.implements Lcom/sec/internal/ims/config/ConfigProvider$IReadConfigParam;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/config/ConfigProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ReadCapDiscoveryParm"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 679
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/ConfigProvider$1;

    .line 679
    invoke-direct {p0}, Lcom/sec/internal/ims/config/ConfigProvider$ReadCapDiscoveryParm;-><init>()V

    return-void
.end method


# virtual methods
.method public readParam(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 3
    .param p1, "param"    # Ljava/lang/String;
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

    .line 682
    const-string v0, "capdiscoveryallowedprefixes"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 683
    const-string/jumbo v0, "root/application/1/capdiscovery/capdiscoverywhitelist/capdiscoveryallowedprefixes/prefix"

    .line 684
    .local v0, "prefixPath":Ljava/lang/String;
    const-string/jumbo v1, "root/application/1/capdiscovery/capdiscoverywhitelist/capdiscoveryallowedprefixes/prefix"

    invoke-static {v1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2600(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 686
    .end local v0    # "prefixPath":Ljava/lang/String;
    :cond_0
    const-string v0, "msgcapvalidity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 687
    const-string v0, "lastseenactive"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 691
    :cond_1
    const-string/jumbo v0, "root/application/1/capdiscovery/"

    .line 692
    .local v0, "capPath":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "root/application/1/capdiscovery/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 688
    .end local v0    # "capPath":Ljava/lang/String;
    :cond_2
    :goto_0
    const-string/jumbo v0, "root/application/1/capdiscovery/ext/joyn/"

    .line 689
    .local v0, "joynPath":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "root/application/1/capdiscovery/ext/joyn/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v1}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    return-object v1
.end method
