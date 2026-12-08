.class public Lcom/sec/internal/ims/imsservice/MnoMap;
.super Ljava/lang/Object;
.source "MnoMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/MnoMap$Param;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "MnoMap"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mCscNetParser:Lcom/sec/internal/ims/imsservice/CscNetParser;

.field private mPhoneId:I

.field private mRssNetParser:Lcom/sec/internal/ims/imsservice/RssNetParser;

.field private mTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/NetworkIdentifier;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 611
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 593
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    .line 597
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mPhoneId:I

    .line 612
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mContext:Landroid/content/Context;

    .line 613
    iput p2, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mPhoneId:I

    .line 614
    new-instance v0, Lcom/sec/internal/ims/imsservice/CscNetParser;

    iget v1, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mPhoneId:I

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/CscNetParser;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mCscNetParser:Lcom/sec/internal/ims/imsservice/CscNetParser;

    .line 615
    new-instance v0, Lcom/sec/internal/ims/imsservice/RssNetParser;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/imsservice/RssNetParser;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mRssNetParser:Lcom/sec/internal/ims/imsservice/RssNetParser;

    .line 616
    invoke-virtual {p0}, Lcom/sec/internal/ims/imsservice/MnoMap;->createTable()V

    .line 617
    return-void
.end method


# virtual methods
.method public createTable()V
    .locals 12

    .line 620
    const-string v0, "MnoMap"

    const-string v1, "createTable: init"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 621
    const/4 v1, 0x0

    .line 622
    .local v1, "netIdList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/NetworkIdentifier;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mRssNetParser:Lcom/sec/internal/ims/imsservice/RssNetParser;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/RssNetParser;->getRssNetwokrInfo()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 623
    .local v3, "rssNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    iget-object v4, v3, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMccMnc:Ljava/lang/String;

    .line 624
    .local v4, "key":Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object v1, v5

    check-cast v1, Ljava/util/List;

    .line 625
    if-nez v1, :cond_0

    .line 626
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v5

    .line 628
    :cond_0
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 629
    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    invoke-interface {v5, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    .end local v3    # "rssNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    .end local v4    # "key":Ljava/lang/String;
    goto :goto_0

    .line 631
    :cond_1
    const-string v2, "from RSS : "

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mCscNetParser:Lcom/sec/internal/ims/imsservice/CscNetParser;

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/CscNetParser;->getCscNetwokrInfo()Ljava/util/ArrayList;

    move-result-object v2

    .line 637
    .local v2, "cscNetInfoList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/imsservice/CscNetwork;>;"
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/CscNetwork;

    .line 638
    .local v4, "cscNetwork":Lcom/sec/internal/ims/imsservice/CscNetwork;
    const/4 v5, 0x0

    .line 639
    .local v5, "found":Z
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/CscNetwork;->mIdentifiers:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 640
    .local v7, "cscNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    iget-object v8, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    iget-object v9, v7, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMccMnc:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 641
    if-nez v1, :cond_2

    goto :goto_2

    .line 642
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 643
    .local v9, "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    invoke-virtual {v9, v7}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->equalsWithoutMnoName(Lcom/sec/internal/ims/imsservice/NetworkIdentifier;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 645
    iget-object v8, v9, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;

    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/imsservice/CscNetwork;->setMnoName(Ljava/lang/String;)V

    .line 646
    const/4 v5, 0x1

    .line 647
    goto :goto_4

    .line 649
    .end local v9    # "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    :cond_3
    goto :goto_3

    .line 650
    :cond_4
    :goto_4
    if-eqz v5, :cond_5

    .line 651
    goto :goto_5

    .line 653
    .end local v7    # "cscNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    :cond_5
    goto :goto_2

    .line 654
    :cond_6
    :goto_5
    if-eqz v5, :cond_c

    .line 656
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "createTable merge: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/CscNetwork;->mNetworkName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    const/4 v6, 0x0

    .line 658
    .local v6, "merged":Z
    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/CscNetwork;->mIdentifiers:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 660
    .local v8, "cscNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    const/4 v6, 0x0

    .line 662
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    iget-object v10, v8, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMccMnc:Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object v1, v9

    check-cast v1, Ljava/util/List;

    .line 663
    if-eqz v1, :cond_8

    .line 664
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 665
    .local v10, "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    invoke-virtual {v10, v8}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->contains(Lcom/sec/internal/ims/imsservice/NetworkIdentifier;)Z

    move-result v11

    if-eqz v11, :cond_7

    .line 667
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "skip: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "contains "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 667
    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    const/4 v6, 0x1

    .line 670
    goto :goto_8

    .line 672
    .end local v10    # "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    :cond_7
    goto :goto_7

    .line 674
    :cond_8
    :goto_8
    if-nez v6, :cond_a

    .line 676
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "add new networkd identifier: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    iget-object v10, v8, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMccMnc:Ljava/lang/String;

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object v1, v9

    check-cast v1, Ljava/util/List;

    .line 678
    if-nez v1, :cond_9

    .line 679
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v9

    .line 681
    :cond_9
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 682
    iget-object v9, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    iget-object v10, v8, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMccMnc:Ljava/lang/String;

    invoke-interface {v9, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 684
    .end local v8    # "cscNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    :cond_a
    goto/16 :goto_6

    .line 685
    .end local v6    # "merged":Z
    :cond_b
    goto :goto_9

    .line 686
    :cond_c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "not found Mno for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/CscNetwork;->mNetworkName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 688
    .end local v4    # "cscNetwork":Lcom/sec/internal/ims/imsservice/CscNetwork;
    .end local v5    # "found":Z
    :goto_9
    goto/16 :goto_1

    .line 689
    :cond_d
    const-string v3, "createTable: result"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 691
    return-void
.end method

.method public dumpTable()V
    .locals 6

    .line 768
    const-string v0, "MnoMap"

    const-string v1, "Mno Mapping Table+++++++++++++++++++++++++++++++++++++++++++++++:\n"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 770
    .local v2, "mccmnc":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 771
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 772
    .local v4, "netid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    .end local v4    # "netid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    goto :goto_1

    .line 774
    .end local v2    # "mccmnc":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 775
    :cond_1
    const-string v1, "Mno Mapping Table-----------------------------------------------:\n"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    return-void
.end method

.method public getMnoName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 10
    .param p1, "mccmnc"    # Ljava/lang/String;
    .param p2, "imsi"    # Ljava/lang/String;
    .param p3, "gid1"    # Ljava/lang/String;
    .param p4, "gid2"    # Ljava/lang/String;
    .param p5, "spname"    # Ljava/lang/String;

    .line 702
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mTable:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 703
    .local v0, "netIdList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/imsservice/NetworkIdentifier;>;"
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/imsservice/MnoMap;->isGcBlockListContains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/sec/internal/ims/util/Mno;->GOOGLEGC:Lcom/sec/internal/ims/util/Mno;

    :goto_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/Mno;->getName()Ljava/lang/String;

    move-result-object v1

    .line 704
    .local v1, "mnoName":Ljava/lang/String;
    if-nez v0, :cond_1

    .line 705
    return-object v1

    .line 708
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 710
    .local v2, "simSubset":Ljava/lang/String;
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-string v5, "MnoMap"

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;

    .line 711
    .local v4, "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_5

    .line 712
    const/4 v6, 0x0

    .line 714
    .local v6, "count_x":I
    :goto_2
    :try_start_0
    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x78

    if-eq v7, v8, :cond_4

    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    .line 715
    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x58

    if-ne v7, v8, :cond_2

    goto :goto_3

    .line 718
    :cond_2
    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 720
    iget-object v3, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v3

    .line 721
    goto/16 :goto_5

    .line 726
    :cond_3
    goto :goto_4

    .line 716
    :cond_4
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 723
    :catch_0
    move-exception v7

    .line 724
    .local v7, "e":Ljava/lang/StringIndexOutOfBoundsException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "invalid subset - mnomap:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", SIM:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    invoke-virtual {v7}, Ljava/lang/StringIndexOutOfBoundsException;->printStackTrace()V

    .line 729
    .end local v6    # "count_x":I
    .end local v7    # "e":Ljava/lang/StringIndexOutOfBoundsException;
    :cond_5
    :goto_4
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid1:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 730
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    invoke-virtual {p3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid1:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 732
    iget-object v1, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;

    .line 733
    goto/16 :goto_5

    .line 736
    :cond_6
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid2:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 737
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    invoke-virtual {p4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid2:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 739
    iget-object v1, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;

    .line 740
    goto :goto_5

    .line 743
    :cond_7
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 745
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    .line 746
    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    .line 748
    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    .line 749
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    iget-object v6, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    invoke-virtual {p5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 751
    iget-object v1, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;

    .line 752
    goto :goto_5

    .line 756
    :cond_8
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSubset:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid1:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mGid2:Ljava/lang/String;

    .line 757
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mSpname:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 759
    iget-object v1, v4, Lcom/sec/internal/ims/imsservice/NetworkIdentifier;->mMnoName:Ljava/lang/String;

    .line 761
    .end local v4    # "tableNetid":Lcom/sec/internal/ims/imsservice/NetworkIdentifier;
    :cond_9
    goto/16 :goto_1

    .line 763
    :cond_a
    :goto_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMnoName: ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ") => "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 764
    return-object v1
.end method

.method public isGcBlockListContains(Ljava/lang/String;)Z
    .locals 3
    .param p1, "mccmnc"    # Ljava/lang/String;

    .line 694
    invoke-static {}, Lcom/sec/internal/ims/config/ImsUtil;->isTablet()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mRssNetParser:Lcom/sec/internal/ims/imsservice/RssNetParser;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RssNetParser;->getGcBlockList()Ljava/util/ArrayList;

    move-result-object v0

    const-string v2, "*"

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 698
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/MnoMap;->mRssNetParser:Lcom/sec/internal/ims/imsservice/RssNetParser;

    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/RssNetParser;->getGcBlockList()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 696
    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
