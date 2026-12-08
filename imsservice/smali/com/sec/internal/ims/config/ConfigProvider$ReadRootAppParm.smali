.class Lcom/sec/internal/ims/config/ConfigProvider$ReadRootAppParm;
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
    name = "ReadRootAppParm"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 559
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/config/ConfigProvider$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/config/ConfigProvider$1;

    .line 559
    invoke-direct {p0}, Lcom/sec/internal/ims/config/ConfigProvider$ReadRootAppParm;-><init>()V

    return-void
.end method


# virtual methods
.method public readParam(Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;
    .locals 6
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

    .line 562
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 563
    .local v0, "readData":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const-string v1, "home_network_domain_name"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 564
    const-string/jumbo v1, "private_user_identity"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 565
    const-string v1, "keep_alive_enabled"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 573
    :cond_0
    const-string/jumbo v1, "public_user_identity"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 576
    const-string/jumbo v1, "root/application/0/public_user_identity_list/"

    .line 577
    .local v1, "addrPath":Ljava/lang/String;
    const-string/jumbo v2, "root/application/0/public_user_identity_list/"

    invoke-static {v2, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v0

    .line 581
    const-string/jumbo v2, "root/application/0/public_user_identity_list/0/public_user_identities/"

    .line 582
    .local v2, "addrUp10Path":Ljava/lang/String;
    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 583
    move-object v3, v0

    goto :goto_0

    :cond_1
    const-string/jumbo v3, "root/application/0/public_user_identity_list/0/public_user_identities/"

    invoke-static {v3, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v3

    :goto_0
    move-object v0, v3

    .line 587
    const-string/jumbo v3, "root/application/0/3gpp_ims/public_user_identity_list/"

    .line 588
    .local v3, "addrUp20Path":Ljava/lang/String;
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 589
    move-object v4, v0

    goto :goto_1

    :cond_2
    const-string/jumbo v4, "root/application/0/3gpp_ims/public_user_identity_list/"

    invoke-static {v4, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v4

    :goto_1
    move-object v0, v4

    .line 590
    return-object v0

    .line 592
    .end local v1    # "addrPath":Ljava/lang/String;
    .end local v2    # "addrUp10Path":Ljava/lang/String;
    .end local v3    # "addrUp20Path":Ljava/lang/String;
    :cond_3
    const-string v1, "address"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 593
    const-string v1, "addresstype"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 598
    :cond_4
    const-string/jumbo v1, "root/application/0/lbo_p-cscf_address/"

    .line 599
    .restart local v1    # "addrPath":Ljava/lang/String;
    const-string/jumbo v2, "root/application/0/lbo_p-cscf_address/"

    invoke-static {v2, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v0

    .line 605
    const-string/jumbo v2, "root/application/0/lbo_p-cscf_address/0/lbo_p-cscf_addresses/"

    .line 606
    .restart local v2    # "addrUp10Path":Ljava/lang/String;
    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    .line 607
    move-object v3, v0

    goto :goto_2

    :cond_5
    const-string/jumbo v3, "root/application/0/lbo_p-cscf_address/0/lbo_p-cscf_addresses/"

    invoke-static {v3, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v3

    :goto_2
    move-object v0, v3

    .line 613
    const-string/jumbo v3, "root/application/0/3gpp_ims/lbo_p-cscf_address/"

    .line 614
    .restart local v3    # "addrUp20Path":Ljava/lang/String;
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 615
    move-object v4, v0

    goto :goto_3

    :cond_6
    const-string/jumbo v4, "root/application/0/3gpp_ims/lbo_p-cscf_address/"

    invoke-static {v4, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v4

    :goto_3
    move-object v0, v4

    .line 621
    const-string/jumbo v4, "root/application/0/3gpp_ims/lbo_p-cscf_addresses/"

    .line 622
    .local v4, "addresUp20Path":Ljava/lang/String;
    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    .line 623
    move-object v5, v0

    goto :goto_4

    :cond_7
    const-string/jumbo v5, "root/application/0/3gpp_ims/lbo_p-cscf_addresses/"

    invoke-static {v5, p1, p2}, Lcom/sec/internal/ims/config/ConfigProvider;->access$2500(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;)Ljava/util/Map;

    move-result-object v5

    :goto_4
    move-object v0, v5

    .line 625
    .end local v1    # "addrPath":Ljava/lang/String;
    .end local v2    # "addrUp10Path":Ljava/lang/String;
    .end local v3    # "addrUp20Path":Ljava/lang/String;
    .end local v4    # "addresUp20Path":Ljava/lang/String;
    :cond_8
    return-object v0

    .line 566
    :cond_9
    :goto_5
    const-string/jumbo v1, "root/application/0/"

    .line 567
    .local v1, "rootAppPath":Ljava/lang/String;
    const-string/jumbo v2, "root/application/0/3gpp_ims/"

    .line 568
    .local v2, "rootAppUp20Path":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "root/application/0/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 569
    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a

    .line 570
    move-object v3, v0

    goto :goto_6

    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "root/application/0/3gpp_ims/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Lcom/sec/internal/ims/config/interfaces/IStorageAdapter;->readAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    :goto_6
    move-object v0, v3

    .line 571
    return-object v0
.end method
