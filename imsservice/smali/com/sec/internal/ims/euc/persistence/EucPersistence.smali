.class public Lcom/sec/internal/ims/euc/persistence/EucPersistence;
.super Ljava/lang/Object;
.source "EucPersistence.java"

# interfaces
.implements Lcom/sec/internal/ims/euc/persistence/IEucPersistence;


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mDb:Landroid/database/sqlite/SQLiteDatabase;

.field private final mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

.field private final mEucSQLiteHelper:Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;

.field private mIsDbOpened:Z


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 320
    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :goto_0
    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 86
    const-class v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/euc/IEucFactory;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "eucFactory"    # Lcom/sec/internal/ims/euc/IEucFactory;

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    .line 94
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucSQLiteHelper:Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;

    .line 95
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/euc/IEucFactory;

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    .line 96
    return-void
.end method

.method private closeCursor(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 777
    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/database/Cursor;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 778
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 780
    :cond_0
    return-void
.end method

.method private createDialogData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IDialogData;
    .locals 7
    .param p1, "cursor"    # Landroid/database/Cursor;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 799
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    new-instance v1, Lcom/sec/internal/ims/euc/data/EucMessageKey;

    .line 800
    const/4 v2, 0x0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 801
    const/4 v4, 0x6

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/euc/data/EucType;

    .line 802
    invoke-virtual {v5}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lcom/sec/internal/ims/euc/data/EucType;

    aget-object v2, v5, v2

    .line 803
    const/4 v5, 0x7

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 802
    invoke-virtual {v2, v5}, Lcom/sec/internal/ims/euc/data/EucType;->getFromId(I)Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v2

    .line 804
    const/16 v5, 0x8

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/sec/internal/ims/euc/data/EucMessageKey;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/EucType;Lcom/sec/ims/util/ImsUri;)V

    .line 805
    const/4 v2, 0x1

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 806
    const/4 v3, 0x2

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 807
    const/4 v4, 0x3

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 808
    const/4 v5, 0x4

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 809
    const/4 v6, 0x5

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 799
    invoke-interface/range {v0 .. v6}, Lcom/sec/internal/ims/euc/IEucFactory;->createDialogData(Lcom/sec/internal/ims/euc/data/EucMessageKey;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/euc/data/IDialogData;

    move-result-object v0

    return-object v0
.end method

.method private createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;
    .locals 11
    .param p1, "cursor"    # Landroid/database/Cursor;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 783
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucFactory:Lcom/sec/internal/ims/euc/IEucFactory;

    new-instance v1, Lcom/sec/internal/ims/euc/data/EucMessageKey;

    .line 784
    const/4 v2, 0x0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 785
    const/16 v4, 0x9

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/sec/internal/ims/euc/data/EucType;

    .line 786
    invoke-virtual {v5}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lcom/sec/internal/ims/euc/data/EucType;

    aget-object v5, v5, v2

    .line 787
    const/4 v6, 0x4

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 786
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/euc/data/EucType;->getFromId(I)Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v5

    .line 788
    const/4 v6, 0x5

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-direct {v1, v3, v4, v5, v6}, Lcom/sec/internal/ims/euc/data/EucMessageKey;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/euc/data/EucType;Lcom/sec/ims/util/ImsUri;)V

    .line 789
    const/4 v3, 0x1

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-ne v4, v3, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    const/16 v5, 0x8

    .line 790
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    .line 791
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-ne v6, v3, :cond_1

    move v6, v3

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    const-class v3, Lcom/sec/internal/ims/euc/data/EucState;

    .line 792
    invoke-virtual {v3}, Ljava/lang/Class;->getEnumConstants()[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lcom/sec/internal/ims/euc/data/EucState;

    aget-object v2, v3, v2

    const/4 v3, 0x3

    .line 793
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 792
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/euc/data/EucState;->getFromId(I)Lcom/sec/internal/ims/euc/data/EucState;

    move-result-object v7

    const/4 v2, 0x6

    .line 794
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    const/4 v2, 0x7

    .line 795
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 783
    move v2, v4

    move-object v3, v5

    move v4, v6

    move-object v5, v7

    move-wide v6, v8

    move-object v8, v10

    invoke-interface/range {v0 .. v8}, Lcom/sec/internal/ims/euc/IEucFactory;->createEucData(Lcom/sec/internal/ims/euc/data/EucMessageKey;ZLjava/lang/String;ZLcom/sec/internal/ims/euc/data/EucState;JLjava/lang/Long;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 768
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    const-string v1, "close()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 770
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mIsDbOpened:Z

    const-string v1, "EucPersistence is already closed!"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 771
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucSQLiteHelper:Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;->close()V

    .line 772
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    .line 773
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mIsDbOpened:Z

    .line 774
    return-void
.end method

.method public getAllEucs(Lcom/sec/internal/ims/euc/data/EucState;Lcom/sec/internal/ims/euc/data/EucType;Ljava/lang/String;)Ljava/util/List;
    .locals 12
    .param p1, "state"    # Lcom/sec/internal/ims/euc/data/EucState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "type"    # Lcom/sec/internal/ims/euc/data/EucType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/euc/data/EucState;",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IEucData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 413
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllEucs: state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    invoke-virtual {p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ownIdentity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 413
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_2

    .line 420
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 422
    .local v0, "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "STATE"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 423
    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 424
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 425
    const-string v3, " AND "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 426
    const-string v4, "TYPE"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 427
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 428
    invoke-virtual {p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 429
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 430
    const-string v2, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    const-string v2, "=\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 433
    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 435
    .local v1, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 436
    .local v11, "whereCondition":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllEucs where "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "EUCRDATA"

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v11

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 440
    if-eqz v2, :cond_0

    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 441
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v4

    if-nez v4, :cond_0

    .line 442
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 443
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 438
    :catchall_0
    move-exception v3

    .end local v0    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v11    # "whereCondition":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "ownIdentity":Ljava/lang/String;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 446
    .restart local v0    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v11    # "whereCondition":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v11    # "whereCondition":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "ownIdentity":Ljava/lang/String;
    throw v4

    .restart local v0    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v11    # "whereCondition":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :cond_0
    if-eqz v2, :cond_1

    invoke-static {v3, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 449
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    nop

    .line 450
    return-object v0

    .line 446
    :catch_0
    move-exception v2

    .line 447
    .local v2, "e":Landroid/database/SQLException;
    sget-object v3, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL Exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 448
    new-instance v3, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v4, "SQL Exception occured!"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 417
    .end local v0    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v2    # "e":Landroid/database/SQLException;
    .end local v11    # "whereCondition":Ljava/lang/String;
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAllEucs(Lcom/sec/internal/ims/euc/data/EucState;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .param p1, "state"    # Lcom/sec/internal/ims/euc/data/EucState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p3, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/euc/data/EucState;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IEucData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 513
    .local p2, "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllEucs: states: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " types: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    iget-object v0, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_4

    .line 518
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 522
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 524
    .local v3, "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 525
    .local v4, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 526
    .local v5, "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v6, "="

    if-eqz v0, :cond_0

    .line 527
    nop

    .line 528
    const-string v0, "TYPE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 529
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 530
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 531
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 532
    nop

    .line 533
    const-string v7, " OR "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 535
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 536
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 539
    :cond_0
    nop

    .line 540
    const-string v0, ") AND "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 541
    const-string v0, "STATE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 544
    const-string v0, " AND "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 545
    const-string v0, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 546
    const-string v0, "=\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    const-string v0, "\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 550
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAllEucs where "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    :try_start_0
    iget-object v7, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v8, "EUCRDATA"

    const/4 v9, 0x0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v7 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v0

    .local v6, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 554
    if-eqz v6, :cond_1

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 555
    :goto_1
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v7

    if-nez v7, :cond_1

    .line 556
    invoke-direct {v1, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 552
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "ownIdentity":Ljava/lang/String;
    :try_start_2
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 560
    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_3
    invoke-static {v7, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "ownIdentity":Ljava/lang/String;
    throw v8

    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :cond_1
    if-eqz v6, :cond_2

    invoke-static {v0, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 563
    .end local v6    # "cursor":Landroid/database/Cursor;
    :cond_2
    nop

    .line 565
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAllEucs return list size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    return-object v3

    .line 560
    :catch_0
    move-exception v0

    .line 561
    .local v0, "e":Landroid/database/SQLException;
    sget-object v6, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SQL Exception "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    new-instance v6, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v7, "SQL Exception occured!"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 519
    .end local v0    # "e":Landroid/database/SQLException;
    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v3, "types list is empty"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 517
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v3, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAllEucs(Ljava/util/List;Lcom/sec/internal/ims/euc/data/EucType;Ljava/lang/String;)Ljava/util/List;
    .locals 16
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p2, "type"    # Lcom/sec/internal/ims/euc/data/EucType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/EucState;",
            ">;",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IEucData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 457
    .local p1, "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllEucs: state: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    iget-object v0, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_4

    .line 462
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 466
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 468
    .local v3, "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 469
    .local v4, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 470
    .local v5, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    nop

    .line 471
    const-string v0, "STATE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    const-string v6, "="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 473
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v7}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 474
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 475
    nop

    .line 476
    const-string v7, " OR "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 478
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v7}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 481
    :cond_0
    nop

    .line 482
    const-string v0, ") AND "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    const-string v0, "TYPE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 485
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 486
    const-string v0, " AND "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 487
    const-string v0, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 488
    const-string v0, "=\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 489
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 490
    const-string v0, "\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 492
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAllEucs where "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    :try_start_0
    iget-object v7, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v8, "EUCRDATA"

    const/4 v9, 0x0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-virtual/range {v7 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v0

    .local v6, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 496
    if-eqz v6, :cond_1

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 497
    :goto_1
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v7

    if-nez v7, :cond_1

    .line 498
    invoke-direct {v1, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 499
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 494
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "ownIdentity":Ljava/lang/String;
    :try_start_2
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 502
    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_3
    invoke-static {v7, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "ownIdentity":Ljava/lang/String;
    throw v8

    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :cond_1
    if-eqz v6, :cond_2

    invoke-static {v0, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 505
    .end local v6    # "cursor":Landroid/database/Cursor;
    :cond_2
    nop

    .line 506
    return-object v3

    .line 502
    :catch_0
    move-exception v0

    .line 503
    .local v0, "e":Landroid/database/SQLException;
    sget-object v6, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SQL Exception "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    new-instance v6, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v7, "SQL Exception occured!"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 463
    .end local v0    # "e":Landroid/database/SQLException;
    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v3, "states list is empty"

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 461
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v3, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getAllEucs(Ljava/util/List;Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 18
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p3, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/EucState;",
            ">;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IEucData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 574
    .local p1, "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .local p2, "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAllEucs: states: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " types: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 574
    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    iget-object v0, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_5

    .line 579
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 585
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 587
    .local v3, "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "("

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 588
    .local v4, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 589
    .local v5, "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v6, " OR "

    const-string v7, "="

    if-eqz v0, :cond_0

    .line 590
    nop

    .line 591
    const-string v0, "TYPE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 592
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 594
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    .line 595
    nop

    .line 596
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 597
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 598
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 599
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 602
    :cond_0
    const-string v0, ") AND ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 603
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .line 604
    .local v8, "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 605
    nop

    .line 606
    const-string v0, "STATE"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 607
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v9}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 609
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 610
    nop

    .line 611
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 613
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 614
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v9}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 617
    :cond_1
    nop

    .line 618
    const-string v0, ") AND "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    const-string v0, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    const-string v0, "=\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 621
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 622
    const-string v0, "\""

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 624
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAllEucs where "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 626
    :try_start_0
    iget-object v9, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v10, "EUCRDATA"

    const/4 v11, 0x0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-virtual/range {v9 .. v17}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v0

    .local v6, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 628
    if-eqz v6, :cond_2

    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 629
    :goto_2
    invoke-interface {v6}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v7

    if-nez v7, :cond_2

    .line 630
    invoke-direct {v1, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 631
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 626
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local v8    # "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "ownIdentity":Ljava/lang/String;
    :try_start_2
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 634
    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local v8    # "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v9, v0

    :try_start_3
    invoke-static {v7, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v8    # "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "ownIdentity":Ljava/lang/String;
    throw v9

    .restart local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local v8    # "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "states":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucState;>;"
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "ownIdentity":Ljava/lang/String;
    :cond_2
    if-eqz v6, :cond_3

    invoke-static {v0, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 637
    .end local v6    # "cursor":Landroid/database/Cursor;
    :cond_3
    nop

    .line 638
    return-object v3

    .line 634
    :catch_0
    move-exception v0

    .line 635
    .local v0, "e":Landroid/database/SQLException;
    sget-object v6, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SQL Exception "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    new-instance v6, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v7, "SQL Exception occured!"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 580
    .end local v0    # "e":Landroid/database/SQLException;
    .end local v3    # "eucrDataList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IEucData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "itType":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v8    # "itState":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucState;>;"
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "types list (size="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 581
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") or states list (size ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") is empty"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 578
    :cond_5
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v3, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDialogs(Ljava/util/List;Lcom/sec/internal/ims/euc/data/EucType;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 20
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p2, "type"    # Lcom/sec/internal/ims/euc/data/EucType;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "lang"    # Ljava/lang/String;
    .param p4    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IDialogData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 246
    .local p1, "eucIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p4, "ownIdentities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDialogsForId: ids: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", type: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " lang: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ownIdentity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 246
    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    iget-object v0, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_5

    .line 252
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v3, v0

    .line 260
    .local v3, "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v4, v0

    .line 262
    .local v4, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 263
    .local v0, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    nop

    .line 264
    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    const-string v5, "ID"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    const-string v6, "=\'"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    const-string v7, "\'"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const-string v9, " OR "

    if-eqz v8, :cond_0

    .line 270
    nop

    .line 271
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 277
    :cond_0
    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    nop

    .line 280
    const-string v8, " AND ("

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    const-string v10, "LANGUAGE"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    const-string v11, "\' OR "

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    const-string v10, "=\'def\')"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    const-string v10, " AND "

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    const-string v10, "TYPE"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 289
    const-string v10, "="

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 290
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v10

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 292
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .line 293
    .end local v0    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .local v10, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    nop

    .line 294
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 295
    const-string v0, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 300
    nop

    .line 301
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 307
    :cond_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 310
    .local v5, "whereCondition":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "select from DIALOG table where "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    :try_start_0
    iget-object v11, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v12, "DIALOG"

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v14, v5

    invoke-virtual/range {v11 .. v19}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v0

    .local v6, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 315
    if-eqz v6, :cond_2

    .line 316
    :goto_2
    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 317
    invoke-direct {v1, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createDialogData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IDialogData;

    move-result-object v7

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 312
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "whereCondition":Ljava/lang/String;
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local v10    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "eucIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "lang":Ljava/lang/String;
    .end local p4    # "ownIdentities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_2
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 320
    .restart local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "whereCondition":Ljava/lang/String;
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local v10    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "eucIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "lang":Ljava/lang/String;
    .restart local p4    # "ownIdentities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_3
    invoke-static {v7, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "whereCondition":Ljava/lang/String;
    .end local v10    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "eucIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .end local p3    # "lang":Ljava/lang/String;
    .end local p4    # "ownIdentities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    throw v8

    .restart local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .restart local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v5    # "whereCondition":Ljava/lang/String;
    .restart local v10    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "eucIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p2    # "type":Lcom/sec/internal/ims/euc/data/EucType;
    .restart local p3    # "lang":Ljava/lang/String;
    .restart local p4    # "ownIdentities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    if-eqz v6, :cond_3

    invoke-static {v0, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 323
    .end local v6    # "cursor":Landroid/database/Cursor;
    :cond_3
    nop

    .line 325
    return-object v3

    .line 320
    :catch_0
    move-exception v0

    .line 321
    .local v0, "e":Landroid/database/SQLException;
    sget-object v6, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SQL Exception "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    new-instance v6, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v7, "SQL Exception occured!"

    invoke-direct {v6, v7}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 253
    .end local v0    # "e":Landroid/database/SQLException;
    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local v4    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v5    # "whereCondition":Ljava/lang/String;
    .end local v10    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "eucIds list (size="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") or ownIdentities list (size ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") is empty"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_5
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v3, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v3}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDialogsByTypes(Lcom/sec/internal/ims/euc/data/EucState;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 10
    .param p1, "state"    # Lcom/sec/internal/ims/euc/data/EucState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .param p3, "lang"    # Ljava/lang/String;
    .param p4, "ownIdentity"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/euc/data/EucState;",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/EucType;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/euc/data/IDialogData;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 333
    .local p2, "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDialogsByTypes: state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    invoke-interface {p2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " lang: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ownIdentity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 333
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_5

    .line 339
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SELECT * FROM "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 344
    const-string v1, "DIALOG"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    const-string v2, " JOIN "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    const-string v2, "EUCRDATA"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    const-string v3, " ON "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "ID"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    const-string v5, "="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    const-string v4, " AND "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "REMOTE_URI"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 359
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "TYPE"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    const-string v8, " WHERE "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "STATE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 365
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 366
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 367
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    const-string v2, "=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\'"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    const-string v6, " AND ("

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "LANGUAGE"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "def"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 372
    .local v0, "query":Ljava/lang/StringBuilder;
    invoke-virtual {p3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, " OR "

    if-nez v8, :cond_0

    .line 373
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 374
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 375
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_0
    const-string v2, ") AND ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 379
    .local v2, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 380
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 382
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 383
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 388
    :cond_1
    const-string v1, ");"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 391
    .local v1, "getDialogsByTypesQuery":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getDialogsByTypes query: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 395
    .local v3, "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 396
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_2

    .line 397
    :goto_1
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 398
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createDialogData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IDialogData;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 395
    :catchall_0
    move-exception v5

    .end local v0    # "query":Ljava/lang/StringBuilder;
    .end local v1    # "getDialogsByTypesQuery":Ljava/lang/String;
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "lang":Ljava/lang/String;
    .end local p4    # "ownIdentity":Ljava/lang/String;
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 401
    .restart local v0    # "query":Ljava/lang/StringBuilder;
    .restart local v1    # "getDialogsByTypesQuery":Ljava/lang/String;
    .restart local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "lang":Ljava/lang/String;
    .restart local p4    # "ownIdentity":Ljava/lang/String;
    :catchall_1
    move-exception v6

    :try_start_3
    invoke-static {v5, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "query":Ljava/lang/StringBuilder;
    .end local v1    # "getDialogsByTypesQuery":Ljava/lang/String;
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .end local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local p3    # "lang":Ljava/lang/String;
    .end local p4    # "ownIdentity":Ljava/lang/String;
    throw v6

    .restart local v0    # "query":Ljava/lang/StringBuilder;
    .restart local v1    # "getDialogsByTypesQuery":Ljava/lang/String;
    .restart local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "state":Lcom/sec/internal/ims/euc/data/EucState;
    .restart local p2    # "types":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .restart local p3    # "lang":Ljava/lang/String;
    .restart local p4    # "ownIdentity":Ljava/lang/String;
    :cond_2
    if-eqz v4, :cond_3

    invoke-static {v5, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 404
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_3
    nop

    .line 406
    sget-object v4, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getDialogsByTypes return list size: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    return-object v3

    .line 401
    :catch_0
    move-exception v4

    .line 402
    .local v4, "e":Landroid/database/SQLException;
    sget-object v5, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SQL Exception "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    new-instance v5, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v6, "SQL Exception occured!"

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 340
    .end local v0    # "query":Ljava/lang/StringBuilder;
    .end local v1    # "getDialogsByTypesQuery":Ljava/lang/String;
    .end local v2    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/euc/data/EucType;>;"
    .end local v3    # "dialogsList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/euc/data/IDialogData;>;"
    .end local v4    # "e":Landroid/database/SQLException;
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "types list is empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 338
    :cond_5
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getEucByKey(Lcom/sec/internal/ims/euc/data/EucMessageKey;)Lcom/sec/internal/ims/euc/data/IEucData;
    .locals 12
    .param p1, "key"    # Lcom/sec/internal/ims/euc/data/EucMessageKey;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 644
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getEucByKey: eucMessageKey="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 646
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_2

    .line 650
    const/4 v0, 0x0

    .line 652
    .local v0, "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ID"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 653
    const-string v2, "=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 654
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getEucId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    const-string v3, "\' AND "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 656
    const-string v3, "TYPE"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 657
    const-string v3, "="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 658
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getEucType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 659
    const-string v3, " AND "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 660
    const-string v4, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 661
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 662
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getOwnIdentity()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 663
    const-string v4, "\'"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 664
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    const-string v3, "REMOTE_URI"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 668
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 669
    .local v1, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 670
    .local v11, "whereCondition":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getEucByKey where "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "EUCRDATA"

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v11

    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 674
    if-eqz v2, :cond_0

    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 675
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v0, v4

    goto :goto_0

    .line 672
    :catchall_0
    move-exception v3

    .end local v0    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v11    # "whereCondition":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "key":Lcom/sec/internal/ims/euc/data/EucMessageKey;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 677
    .restart local v0    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .restart local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v11    # "whereCondition":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "key":Lcom/sec/internal/ims/euc/data/EucMessageKey;
    :catchall_1
    move-exception v4

    :try_start_3
    invoke-static {v3, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v11    # "whereCondition":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "key":Lcom/sec/internal/ims/euc/data/EucMessageKey;
    throw v4

    .restart local v0    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .restart local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v11    # "whereCondition":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "key":Lcom/sec/internal/ims/euc/data/EucMessageKey;
    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    invoke-static {v3, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 680
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    nop

    .line 681
    return-object v0

    .line 677
    :catch_0
    move-exception v2

    .line 678
    .local v2, "e":Landroid/database/SQLException;
    sget-object v3, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL Exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    new-instance v3, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v4, "SQL Exception occured!"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 647
    .end local v0    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v1    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v2    # "e":Landroid/database/SQLException;
    .end local v11    # "whereCondition":Ljava/lang/String;
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getVolatileEucByMostRecentTimeout(Ljava/util/List;)Lcom/sec/internal/ims/euc/data/IEucData;
    .locals 19
    .param p1    # Ljava/util/List;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation

        .annotation build Landroid/support/annotation/Size;
            min = 0x1L
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/sec/internal/ims/euc/data/IEucData;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 688
    .local p1, "identities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getVolatileEucByMostRecentTimeout for identities: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 689
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v3

    .line 688
    invoke-static {v3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 691
    iget-object v0, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_5

    .line 693
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 697
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 698
    const-string v2, "STATE"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 699
    const-string v3, "="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/sec/internal/ims/euc/data/EucState;->ACCEPTED_NOT_SENT:Lcom/sec/internal/ims/euc/data/EucState;

    .line 700
    invoke-virtual {v4}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 701
    const-string v4, " OR "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 702
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/euc/data/EucState;->REJECTED_NOT_SENT:Lcom/sec/internal/ims/euc/data/EucState;

    .line 704
    invoke-virtual {v5}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 705
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 706
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 707
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/euc/data/EucState;->NONE:Lcom/sec/internal/ims/euc/data/EucState;

    .line 708
    invoke-virtual {v2}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 709
    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 710
    const-string v5, " AND "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 711
    const-string v5, "TYPE"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/euc/data/EucType;->VOLATILE:Lcom/sec/internal/ims/euc/data/EucType;

    .line 713
    invoke-virtual {v5}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 715
    .local v5, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .line 716
    .local v6, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 717
    nop

    .line 718
    const-string v0, " AND ("

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 719
    const-string v0, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 720
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    const-string v7, "=\""

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 722
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 723
    const-string v8, "\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 725
    nop

    .line 726
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 728
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 729
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 730
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 731
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 733
    :cond_0
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    :cond_1
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 737
    .local v2, "whereCondition":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getVolatileEucByMostRecentTimeout where "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    const/4 v3, 0x0

    .line 740
    .local v3, "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    :try_start_0
    iget-object v10, v1, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v11, "EUCRDATA"

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v17, "TIMEOUT"

    const/16 v18, 0x0

    move-object v13, v2

    invoke-virtual/range {v10 .. v18}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, v0

    .local v4, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 742
    if-eqz v4, :cond_2

    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 743
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->createEucData(Landroid/database/Cursor;)Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v3, v7

    goto :goto_1

    .line 740
    :catchall_0
    move-exception v0

    move-object v7, v0

    .end local v2    # "whereCondition":Ljava/lang/String;
    .end local v3    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v5    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v6    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "identities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :try_start_2
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 745
    .restart local v2    # "whereCondition":Ljava/lang/String;
    .restart local v3    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v6    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "identities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_1
    move-exception v0

    move-object v8, v0

    :try_start_3
    invoke-static {v7, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v2    # "whereCondition":Ljava/lang/String;
    .end local v3    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v5    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v6    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .end local p1    # "identities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    throw v8

    .restart local v2    # "whereCondition":Ljava/lang/String;
    .restart local v3    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .restart local v5    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .restart local v6    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/euc/persistence/EucPersistence;
    .restart local p1    # "identities":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    :goto_1
    if-eqz v4, :cond_3

    invoke-static {v0, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Landroid/database/SQLException; {:try_start_3 .. :try_end_3} :catch_0

    .line 748
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_3
    nop

    .line 749
    return-object v3

    .line 745
    :catch_0
    move-exception v0

    .line 746
    .local v0, "e":Landroid/database/SQLException;
    sget-object v4, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SQL Exception "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 747
    new-instance v4, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v7, "SQL Exception occured!"

    invoke-direct {v4, v7}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 694
    .end local v0    # "e":Landroid/database/SQLException;
    .end local v2    # "whereCondition":Ljava/lang/String;
    .end local v3    # "eucrData":Lcom/sec/internal/ims/euc/data/IEucData;
    .end local v5    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v6    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "identities list is empty"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 692
    :cond_5
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v2, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v2}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insertAutoconfUserConsent(Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;)V
    .locals 12
    .param p1, "userConsentData"    # Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 205
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    const-string v1, "insertAutoconfUserConsent"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    if-eqz p1, :cond_4

    .line 209
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_3

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "config"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getTimestamp()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 213
    .local v0, "userConsentId":Ljava/lang/String;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 214
    .local v1, "cv":Landroid/content/ContentValues;
    const-string v2, "ID"

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->isUserAccept()Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Lcom/sec/internal/ims/euc/data/EucState;->ACCEPTED:Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v3

    goto :goto_0

    .line 216
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/euc/data/EucState;->REJECTED:Lcom/sec/internal/ims/euc/data/EucState;

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v3

    .line 215
    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "STATE"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 217
    sget-object v3, Lcom/sec/internal/ims/euc/data/EucType;->EULA:Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "TYPE"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 218
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getTimestamp()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v5, "TIMESTAMP"

    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 219
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v3

    const-string v5, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v1, v5, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    iget-object v3, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v6, 0x0

    const-string v7, "EUCRDATA"

    invoke-virtual {v3, v7, v6, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v7

    .line 223
    .local v7, "id":J
    const-wide/16 v9, -0x1

    cmp-long v3, v7, v9

    const-string v11, "No records were inserted"

    if-eqz v3, :cond_2

    .line 227
    invoke-virtual {v1}, Landroid/content/ContentValues;->clear()V

    .line 228
    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    sget-object v2, Lcom/sec/internal/ims/euc/data/EucType;->EULA:Lcom/sec/internal/ims/euc/data/EucType;

    invoke-virtual {v2}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v4, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 230
    const-string v2, "LANGUAGE"

    const-string v3, "def"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getConsentMsgTitle()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SUBJECT"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getConsentMsgMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TEXT"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/AutoconfUserConsentData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-object v2, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const-string v3, "DIALOG"

    invoke-virtual {v2, v3, v6, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 237
    .end local v7    # "id":J
    .local v2, "id":J
    cmp-long v4, v2, v9

    if-eqz v4, :cond_1

    .line 240
    return-void

    .line 238
    :cond_1
    new-instance v4, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    invoke-direct {v4, v11}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 224
    .end local v2    # "id":J
    .restart local v7    # "id":J
    :cond_2
    new-instance v2, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    invoke-direct {v2, v11}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 210
    .end local v0    # "userConsentId":Ljava/lang/String;
    .end local v1    # "cv":Landroid/content/ContentValues;
    .end local v7    # "id":J
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 208
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string/jumbo v1, "userConsentData is null"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insertDialogs(Lcom/sec/internal/ims/euc/data/IEucQuery;)V
    .locals 7
    .param p1, "query"    # Lcom/sec/internal/ims/euc/data/IEucQuery;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 170
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    const-string v1, "insert DialogData to database"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    if-eqz p1, :cond_4

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_3

    .line 178
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucQuery;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/euc/data/IDialogData;

    .line 179
    .local v1, "dialog":Lcom/sec/internal/ims/euc/data/IDialogData;
    if-nez v1, :cond_0

    .line 180
    sget-object v2, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    const-string v3, "dialog is null"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 182
    :cond_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 183
    .local v2, "cv":Landroid/content/ContentValues;
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getKey()Lcom/sec/internal/ims/euc/data/EucMessageKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getEucId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ID"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucQuery;->getEucData()Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/euc/data/IEucData;->getType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "TYPE"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 185
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getLanguage()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LANGUAGE"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getText()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TEXT"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getSubject()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SUBJECT"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getAcceptButton()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ACCEPT_BUTTON"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getRejectButton()Ljava/lang/String;

    move-result-object v3

    const-string v4, "REJECT_BUTTON"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucQuery;->getEucData()Lcom/sec/internal/ims/euc/data/IEucData;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/euc/data/IEucData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-interface {v1}, Lcom/sec/internal/ims/euc/data/IDialogData;->getKey()Lcom/sec/internal/ims/euc/data/EucMessageKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->encode()Ljava/lang/String;

    move-result-object v3

    const-string v4, "REMOTE_URI"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    iget-object v3, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v4, 0x0

    const-string v5, "DIALOG"

    invoke-virtual {v3, v5, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 195
    .local v3, "id":J
    const-wide/16 v5, -0x1

    cmp-long v5, v3, v5

    if-eqz v5, :cond_1

    .line 199
    .end local v1    # "dialog":Lcom/sec/internal/ims/euc/data/IDialogData;
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "id":J
    :goto_1
    goto/16 :goto_0

    .line 196
    .restart local v1    # "dialog":Lcom/sec/internal/ims/euc/data/IDialogData;
    .restart local v2    # "cv":Landroid/content/ContentValues;
    .restart local v3    # "id":J
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v5, "No records were inserted"

    invoke-direct {v0, v5}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 200
    .end local v1    # "dialog":Lcom/sec/internal/ims/euc/data/IDialogData;
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "id":J
    :cond_2
    return-void

    .line 175
    :cond_3
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 173
    :cond_4
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "DialogData is null"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public insertEuc(Lcom/sec/internal/ims/euc/data/IEucData;)V
    .locals 5
    .param p1, "eucData"    # Lcom/sec/internal/ims/euc/data/IEucData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 142
    if-eqz p1, :cond_2

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_1

    .line 147
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insert EUCData to database for User Identity"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 147
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 151
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ID"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 152
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getPin()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "PIN"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 153
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getExternal()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "EXTERNAL"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 154
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getState()Lcom/sec/internal/ims/euc/data/EucState;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "STATE"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 155
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "TYPE"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 156
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->encode()Ljava/lang/String;

    move-result-object v1

    const-string v2, "REMOTE_URI"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "TIMESTAMP"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 158
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getTimeOut()Ljava/lang/Long;

    move-result-object v1

    const-string v2, "TIMEOUT"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 159
    invoke-interface {p1}, Lcom/sec/internal/ims/euc/data/IEucData;->getOwnIdentity()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    iget-object v1, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v2, 0x0

    const-string v3, "EUCRDATA"

    invoke-virtual {v1, v3, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 163
    .local v1, "id":J
    const-wide/16 v3, -0x1

    cmp-long v3, v1, v3

    if-eqz v3, :cond_0

    .line 166
    return-void

    .line 164
    :cond_0
    new-instance v3, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v4, "No records were inserted"

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 145
    .end local v0    # "cv":Landroid/content/ContentValues;
    .end local v1    # "id":J
    :cond_1
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "eucData is null"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public open()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 754
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "open()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    iget-boolean v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mIsDbOpened:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const-string v2, "EucPersistence is already opened!"

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/Preconditions;->checkState(ZLjava/lang/Object;)V

    .line 758
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mEucSQLiteHelper:Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/euc/persistence/EucSQLiteHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 761
    nop

    .line 763
    iput-boolean v1, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mIsDbOpened:Z

    .line 764
    return-void

    .line 759
    :catch_0
    move-exception v0

    .line 760
    .local v0, "e":Landroid/database/sqlite/SQLiteException;
    new-instance v1, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v2, "Failure, unable to open persistence!"

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public updateEuc(Lcom/sec/internal/ims/euc/data/EucMessageKey;Lcom/sec/internal/ims/euc/data/EucState;Ljava/lang/String;)V
    .locals 6
    .param p1, "key"    # Lcom/sec/internal/ims/euc/data/EucMessageKey;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "state"    # Lcom/sec/internal/ims/euc/data/EucState;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "pin"    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;
        }
    .end annotation

    .line 101
    sget-object v0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateEuc with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " to state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " or PIN="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_2

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ID"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 108
    const-string v1, "=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getEucId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    const-string v2, "\' AND "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    const-string v3, "TYPE"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    const-string v3, "="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getEucType()Lcom/sec/internal/ims/euc/data/EucType;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/euc/data/EucType;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    const-string v3, " AND "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string v3, "SUBSCRIBER_IDENTITY"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getOwnIdentity()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    const-string v2, "REMOTE_URI"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    invoke-virtual {p1}, Lcom/sec/internal/ims/euc/data/EucMessageKey;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->encode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 124
    .local v0, "whereConditionBuilder":Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 125
    .local v1, "whereCondition":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "update EUCData where "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 128
    .local v2, "updateEucrValues":Landroid/content/ContentValues;
    invoke-virtual {p2}, Lcom/sec/internal/ims/euc/data/EucState;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "STATE"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 129
    if-eqz p3, :cond_0

    .line 130
    const-string v3, "USER_PIN"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/euc/persistence/EucPersistence;->mDb:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v4, 0x0

    const-string v5, "EUCRDATA"

    invoke-virtual {v3, v5, v2, v1, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 135
    .local v3, "updatedCount":I
    if-eqz v3, :cond_1

    .line 138
    return-void

    .line 136
    :cond_1
    new-instance v4, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v5, "No records were updated"

    invoke-direct {v4, v5}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 104
    .end local v0    # "whereConditionBuilder":Ljava/lang/StringBuilder;
    .end local v1    # "whereCondition":Ljava/lang/String;
    .end local v2    # "updateEucrValues":Landroid/content/ContentValues;
    .end local v3    # "updatedCount":I
    :cond_2
    new-instance v0, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;

    const-string v1, "db instance is null, no access to EUCR database"

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/euc/persistence/EucPersistenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
