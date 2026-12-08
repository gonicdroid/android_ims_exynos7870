.class public Lcom/sec/internal/ims/scab/CABConsumerRequest;
.super Ljava/lang/Object;
.source "CABConsumerRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;,
        Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    }
.end annotation


# static fields
.field private static final CONTACT_READ_LIMIT:I = 0x1388

.field private static final TAG:Ljava/lang/String; = "CABRequest"


# instance fields
.field public mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

.field public mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

.field public mRequestId:I

.field public mRowId:J


# direct methods
.method public constructor <init>(ILcom/sec/internal/ims/scab/CABConsumerRequest$Range;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;J)V
    .locals 0
    .param p1, "reqId"    # I
    .param p2, "range"    # Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    .param p3, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p4, "rowId"    # J

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput p1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    .line 24
    iput-object p2, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    .line 25
    iput-object p3, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 26
    iput-wide p4, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRowId:J

    .line 27
    return-void
.end method

.method public static adjustMaxRange(Ljava/util/List;)Landroid/util/SparseArray;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;)",
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;>;"
        }
    .end annotation

    .line 31
    .local p0, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "adjustMaxRange, ranges:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABRequest"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    new-instance v0, Lcom/sec/internal/ims/scab/CABConsumerRequest$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/scab/CABConsumerRequest$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 38
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 40
    .local v0, "max":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 41
    .local v2, "remained":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    .line 42
    .local v3, "result":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;>;"
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    const-wide/16 v4, 0x0

    .line 44
    .local v4, "count":J
    const/4 v6, 0x0

    .line 45
    .local v6, "gotMax":Z
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    .local v7, "i":I
    :goto_0
    if-ltz v7, :cond_4

    .line 46
    const-wide/16 v9, 0x1

    if-nez v6, :cond_2

    .line 47
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v11}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->getSize()J

    move-result-wide v11

    add-long/2addr v11, v4

    const-wide/16 v13, 0x1388

    cmp-long v11, v11, v13

    if-lez v11, :cond_1

    .line 48
    const/4 v6, 0x1

    .line 51
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    iget-wide v11, v11, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 52
    .local v11, "index":J
    :goto_1
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    iget-wide v13, v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    cmp-long v13, v11, v13

    if-gtz v13, :cond_0

    .line 53
    new-instance v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-direct {v13, v11, v12, v11, v12}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    add-long/2addr v11, v9

    goto :goto_1

    .line 56
    .end local v11    # "index":J
    :cond_0
    goto :goto_3

    .line 57
    :cond_1
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v9}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->getSize()J

    move-result-wide v9

    add-long/2addr v4, v9

    .line 58
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 61
    :cond_2
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    iget-wide v11, v11, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 62
    .restart local v11    # "index":J
    :goto_2
    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    iget-wide v13, v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    cmp-long v13, v11, v13

    if-gtz v13, :cond_3

    .line 63
    new-instance v13, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-direct {v13, v11, v12, v11, v12}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    add-long/2addr v11, v9

    goto :goto_2

    .line 45
    .end local v11    # "index":J
    :cond_3
    :goto_3
    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    .line 68
    .end local v7    # "i":I
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "max range list: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "remained range list: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    const/4 v1, 0x0

    invoke-virtual {v3, v1, v0}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 71
    invoke-virtual {v3, v8, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 72
    return-object v3
.end method

.method private static convertToNums(Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 118
    .local p0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "convertToNums:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABRequest"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 120
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz p0, :cond_1

    .line 121
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 123
    .local v3, "s":Ljava/lang/String;
    if-eqz v3, :cond_0

    :try_start_0
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 124
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 125
    .local v4, "value":J
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 127
    .end local v4    # "value":J
    :catch_0
    move-exception v4

    .line 128
    .local v4, "e":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NumberFormatException:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 129
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_0
    :goto_1
    nop

    .line 130
    .end local v3    # "s":Ljava/lang/String;
    :goto_2
    goto :goto_0

    .line 132
    :cond_1
    return-object v0
.end method

.method public static getListOfRange(Ljava/util/List;Z)Ljava/util/List;
    .locals 13
    .param p1, "splitOnebyOne"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;"
        }
    .end annotation

    .line 76
    .local p0, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getListOfRange:splitOnebyOne-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABRequest"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    .local v0, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    invoke-static {p0}, Lcom/sec/internal/ims/scab/CABConsumerRequest;->convertToNums(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 79
    .local v2, "numbers":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-eqz v2, :cond_8

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 82
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1

    .line 83
    new-instance v3, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-direct {v3, v5, v6, v7, v8}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3

    .line 85
    :cond_1
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 86
    if-nez p1, :cond_6

    .line 87
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 88
    .local v3, "low":J
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v5

    if-ge v6, v7, :cond_5

    .line 89
    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v8, v6, 0x1

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    if-ne v7, v8, :cond_2

    .line 90
    goto/16 :goto_1

    .line 93
    :cond_2
    add-int/lit8 v7, v6, 0x1

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x1

    add-long/2addr v9, v11

    cmp-long v7, v7, v9

    if-nez v7, :cond_3

    const-wide/16 v7, 0x1388

    add-int/lit8 v9, v6, 0x1

    .line 94
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    sub-long/2addr v9, v3

    cmp-long v7, v7, v9

    if-lez v7, :cond_3

    .line 95
    add-int/lit8 v7, v6, 0x2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    if-ne v7, v8, :cond_4

    .line 96
    new-instance v7, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    add-int/lit8 v8, v6, 0x1

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-direct {v7, v3, v4, v8, v9}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 99
    :cond_3
    new-instance v7, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-direct {v7, v3, v4, v8, v9}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    add-int/lit8 v7, v6, 0x1

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 101
    add-int/lit8 v7, v6, 0x1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v5

    if-ne v7, v8, :cond_4

    .line 102
    new-instance v7, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-direct {v7, v3, v4, v3, v4}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    :cond_4
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    .line 107
    .end local v3    # "low":J
    .end local v6    # "i":I
    :cond_5
    goto :goto_3

    .line 108
    :cond_6
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 109
    new-instance v4, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 113
    .end local v3    # "i":I
    :cond_7
    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "out: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    return-object v0

    .line 80
    :cond_8
    :goto_4
    return-object v0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 2

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", reqId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRequestId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", range: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABConsumerRequest;->mRange:Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
