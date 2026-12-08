.class public Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
.super Ljava/lang/Object;
.source "CABBufferDBAccessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "CABBufferDBAccessor"

.field private static mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 65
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
    .locals 2

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 36
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    .line 40
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getInitialConsumerRequestId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 41
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getInitialBusinessRequestId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 42
    return-void
.end method

.method private checkPendingBusinessContacts(Ljava/util/Set;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;IJ)V
    .locals 20
    .param p2, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p3, "msisdn"    # Ljava/lang/String;
    .param p4, "xdmAction"    # I
    .param p5, "reqRowId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;",
            "Ljava/lang/String;",
            "IJ)V"
        }
    .end annotation

    .line 629
    .local p1, "contacts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const-string v0, "contact_id =?"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "checkPendingBusinessContacts: action-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", msisdn-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", contacts-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "CABBufferDBAccessor"

    invoke-static {v6, v5}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 631
    if-eqz v2, :cond_7

    if-nez v4, :cond_0

    move/from16 v2, p4

    goto/16 :goto_4

    .line 635
    :cond_0
    iget-object v5, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v6, "sync_complete"

    const-string/jumbo v7, "sync_action"

    const-string v8, "_id"

    const-string/jumbo v9, "xdm_contact_id"

    filled-new-array {v9, v8, v7, v6}, [Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v4, v12, v13

    const/4 v14, 0x0

    const-string v15, "msisdn =?"

    invoke-virtual {v5, v10, v15, v12, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 641
    .local v5, "cr":Landroid/database/Cursor;
    if-eqz v5, :cond_4

    .line 642
    :goto_0
    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 643
    nop

    .line 644
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 643
    invoke-static {v10}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v10

    .line 645
    .local v10, "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v5, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 646
    .local v15, "id":J
    nop

    .line 647
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 646
    invoke-interface {v5, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 648
    .local v12, "xdmId":Ljava/lang/String;
    nop

    .line 649
    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 648
    invoke-interface {v5, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 650
    .local v14, "complete":I
    invoke-interface {v2, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2

    .line 653
    if-nez v14, :cond_1

    sget-object v13, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v3, v13, :cond_1

    sget-object v13, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v10, v13, :cond_1

    .line 655
    invoke-interface {v2, v12}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 658
    :cond_1
    iget-object v13, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v2, v11, [Ljava/lang/String;

    .line 660
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v18

    const/16 v17, 0x0

    aput-object v18, v2, v17

    .line 658
    invoke-virtual {v13, v0, v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContactEmails(Ljava/lang/String;[Ljava/lang/String;)V

    .line 661
    iget-object v2, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v13, v11, [Ljava/lang/String;

    .line 663
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v18

    const/16 v17, 0x0

    aput-object v18, v13, v17

    .line 661
    invoke-virtual {v2, v0, v13}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContactPhones(Ljava/lang/String;[Ljava/lang/String;)V

    .line 664
    iget-object v2, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v13, "_id =?"

    move-object/from16 v18, v0

    new-array v0, v11, [Ljava/lang/String;

    .line 665
    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v19

    const/16 v17, 0x0

    aput-object v19, v0, v17

    .line 664
    invoke-virtual {v2, v13, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContacts(Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 650
    :cond_2
    move-object/from16 v18, v0

    .line 667
    .end local v10    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v12    # "xdmId":Ljava/lang/String;
    .end local v14    # "complete":I
    .end local v15    # "id":J
    :goto_1
    move-object/from16 v2, p1

    move-object/from16 v0, v18

    const/4 v13, 0x0

    const/4 v14, 0x0

    goto :goto_0

    .line 669
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move/from16 v2, p4

    if-ne v2, v0, :cond_5

    .line 671
    :try_start_1
    iget-object v0, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v6, "msisdn =? AND _id !=?"

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v4, v7, v8

    .line 674
    invoke-static/range {p5 .. p6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v11

    .line 671
    invoke-virtual {v0, v6, v7}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContactRequests(Ljava/lang/String;[Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 635
    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move/from16 v2, p4

    :goto_2
    move-object v6, v0

    .end local v5    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "contacts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p2    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local p3    # "msisdn":Ljava/lang/String;
    .end local p4    # "xdmAction":I
    .end local p5    # "reqRowId":J
    :try_start_2
    throw v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 677
    .restart local v5    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "contacts":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local p2    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .restart local p3    # "msisdn":Ljava/lang/String;
    .restart local p4    # "xdmAction":I
    .restart local p5    # "reqRowId":J
    :catchall_2
    move-exception v0

    move-object v7, v0

    invoke-static {v6, v5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v7

    .line 641
    :cond_4
    move/from16 v2, p4

    .line 677
    :cond_5
    :goto_3
    if-eqz v5, :cond_6

    const/4 v0, 0x0

    invoke-static {v0, v5}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 678
    .end local v5    # "cr":Landroid/database/Cursor;
    :cond_6
    return-void

    .line 631
    :cond_7
    move/from16 v2, p4

    .line 632
    :goto_4
    return-void
.end method

.method private checkPendingConsumerContacts(Ljava/util/List;ZLcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;)Ljava/util/List;
    .locals 18
    .param p2, "splitOnebyOne"    # Z
    .param p3, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;"
        }
    .end annotation

    .line 576
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "checkPendingConsumerContacts(): "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", split: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "CABBufferDBAccessor"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v4, v0, :cond_0

    if-nez v3, :cond_0

    .line 580
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupConsumerTable()V

    .line 581
    invoke-static/range {p1 .. p2}, Lcom/sec/internal/ims/scab/CABConsumerRequest;->getListOfRange(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 585
    :cond_0
    const/4 v0, 0x0

    invoke-static {v2, v0}, Lcom/sec/internal/ims/scab/CABConsumerRequest;->getListOfRange(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v6

    .line 586
    .local v6, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    .line 587
    .local v8, "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    iget-object v9, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v10, "sync_complete"

    const-string/jumbo v11, "sync_action"

    const-string/jumbo v12, "raw_contact_id"

    const-string v13, "_id"

    filled-new-array {v13, v12, v11, v10}, [Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/String;

    iget-wide v0, v8, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    .line 594
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v15, v1

    const/4 v0, 0x1

    iget-wide v1, v8, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v15, v0

    .line 587
    const/4 v0, 0x0

    const-string/jumbo v1, "raw_contact_id <=? AND raw_contact_id >=?"

    invoke-virtual {v9, v14, v1, v15, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 595
    .local v1, "pending":Landroid/database/Cursor;
    if-nez v1, :cond_1

    :try_start_0
    const-string/jumbo v2, "pending cursor null"

    goto :goto_1

    .line 596
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "CABConsumerContact size:"

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 595
    :goto_1
    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 597
    if-eqz v1, :cond_5

    .line 598
    :goto_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 599
    nop

    .line 600
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 599
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 601
    .local v14, "id":J
    nop

    .line 602
    invoke-interface {v1, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 601
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 603
    .local v2, "rawContactId":Ljava/lang/String;
    nop

    .line 604
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 603
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v9

    .line 605
    .local v9, "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    nop

    .line 606
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 605
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 607
    .local v0, "complete":I
    if-nez v0, :cond_3

    move/from16 v16, v0

    .end local v0    # "complete":I
    .local v16, "complete":I
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v4, v0, :cond_2

    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v9, v0, :cond_2

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "remove rawContactId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 610
    move-object/from16 v3, p1

    :try_start_2
    invoke-interface {v3, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 587
    .end local v2    # "rawContactId":Ljava/lang/String;
    .end local v9    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v14    # "id":J
    .end local v16    # "complete":I
    :catchall_0
    move-exception v0

    goto :goto_3

    .line 607
    .restart local v2    # "rawContactId":Ljava/lang/String;
    .restart local v9    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .restart local v14    # "id":J
    .restart local v16    # "complete":I
    :cond_2
    move-object/from16 v3, p1

    goto :goto_4

    .line 587
    .end local v2    # "rawContactId":Ljava/lang/String;
    .end local v9    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v14    # "id":J
    .end local v16    # "complete":I
    :catchall_1
    move-exception v0

    move-object/from16 v3, p1

    :goto_3
    move-object/from16 v2, p0

    goto :goto_6

    .line 607
    .restart local v0    # "complete":I
    .restart local v2    # "rawContactId":Ljava/lang/String;
    .restart local v9    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .restart local v14    # "id":J
    :cond_3
    move-object/from16 v3, p1

    move/from16 v16, v0

    .line 618
    .end local v0    # "complete":I
    .restart local v16    # "complete":I
    :goto_4
    move-object/from16 v17, v2

    move-object/from16 v2, p0

    .end local v2    # "rawContactId":Ljava/lang/String;
    .local v17, "rawContactId":Ljava/lang/String;
    :try_start_3
    iget-object v0, v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v0, v14, v15}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactsByRowId(J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 619
    .end local v9    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v14    # "id":J
    .end local v16    # "complete":I
    .end local v17    # "rawContactId":Ljava/lang/String;
    move/from16 v3, p2

    const/4 v0, 0x0

    goto :goto_2

    .line 587
    :catchall_2
    move-exception v0

    goto :goto_6

    .line 598
    :cond_4
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    goto :goto_5

    .line 597
    :cond_5
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    .line 621
    :goto_5
    if-eqz v1, :cond_6

    const/4 v0, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 622
    .end local v1    # "pending":Landroid/database/Cursor;
    .end local v8    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    :cond_6
    move-object v1, v2

    move-object v2, v3

    const/4 v0, 0x0

    move/from16 v3, p2

    goto/16 :goto_0

    .line 587
    .restart local v1    # "pending":Landroid/database/Cursor;
    .restart local v8    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    :catchall_3
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    :goto_6
    move-object v5, v0

    .end local v1    # "pending":Landroid/database/Cursor;
    .end local v6    # "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    .end local v8    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "splitOnebyOne":Z
    .end local p3    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    :try_start_4
    throw v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 621
    .restart local v1    # "pending":Landroid/database/Cursor;
    .restart local v6    # "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    .restart local v8    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p2    # "splitOnebyOne":Z
    .restart local p3    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    :catchall_4
    move-exception v0

    move-object v7, v0

    if-eqz v1, :cond_7

    invoke-static {v5, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_7
    throw v7

    .line 623
    .end local v1    # "pending":Landroid/database/Cursor;
    .end local v8    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    :cond_8
    move-object v3, v2

    move-object v2, v1

    invoke-static/range {p1 .. p2}, Lcom/sec/internal/ims/scab/CABConsumerRequest;->getListOfRange(Ljava/util/List;Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private getAddressContentValues(Lcom/sec/internal/ims/scab/Contact$Address;J)Landroid/content/ContentValues;
    .locals 3
    .param p1, "address"    # Lcom/sec/internal/ims/scab/Contact$Address;
    .param p2, "contactId"    # J

    .line 1018
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1019
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "contact_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1020
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1021
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mFormattedAddress:Ljava/lang/String;

    const-string v2, "formatted_address"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1024
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1025
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mLabel:Ljava/lang/String;

    const-string v2, "label"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1027
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1028
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mType:Ljava/lang/String;

    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPref:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPref:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1031
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPref:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getPreference(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "preference"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1033
    :cond_3
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 1034
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCountry:Ljava/lang/String;

    const-string v2, "country"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1036
    :cond_4
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 1037
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mRegion:Ljava/lang/String;

    const-string/jumbo v2, "state"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1039
    :cond_5
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1040
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mCity:Ljava/lang/String;

    const-string v2, "city"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    :cond_6
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 1043
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mStreet:Ljava/lang/String;

    const-string/jumbo v2, "street"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1045
    :cond_7
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    if-eqz v1, :cond_8

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 1046
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$Address;->mPostcode:Ljava/lang/String;

    const-string/jumbo v2, "postcode"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1048
    :cond_8
    return-object v0
.end method

.method private getBusinessRequestId()I
    .locals 5

    .line 750
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 752
    .local v0, "oldValue":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBusinessRequestId: old: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CABBufferDBAccessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 753
    const v1, 0x7fffffff

    if-ge v0, v1, :cond_0

    .line 754
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .local v1, "newValue":I
    goto :goto_0

    .line 756
    .end local v1    # "newValue":I
    :cond_0
    const/4 v1, 0x0

    .line 757
    .restart local v1    # "newValue":I
    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 759
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getBusinessRequestId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    return v1
.end method

.method private getConsumerRequestId()I
    .locals 5

    .line 400
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 402
    .local v0, "oldValue":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getConsumerRequestId: old: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CABBufferDBAccessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    const v1, 0x7fffffff

    if-ge v0, v1, :cond_0

    .line 404
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .local v1, "newValue":I
    goto :goto_0

    .line 406
    .end local v1    # "newValue":I
    :cond_0
    const/4 v1, 0x0

    .line 407
    .restart local v1    # "newValue":I
    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 409
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getConsumerRequestId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 410
    return v1
.end method

.method private getConsumerRequestRowIds(I)Ljava/util/Set;
    .locals 7
    .param p1, "requestId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 241
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 242
    .local v0, "rowIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v2, "_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    .line 245
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 242
    const/4 v5, 0x0

    const-string/jumbo v6, "request_id =?"

    invoke-virtual {v1, v3, v6, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 247
    .local v1, "currentRequest":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 248
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 249
    nop

    .line 250
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 249
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 251
    .local v3, "row":Ljava/lang/Long;
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    nop

    .end local v3    # "row":Ljava/lang/Long;
    goto :goto_0

    .line 242
    :catchall_0
    move-exception v2

    .end local v0    # "rowIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v1    # "currentRequest":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "requestId":I
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 254
    .restart local v0    # "rowIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v1    # "currentRequest":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "requestId":I
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v5, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 256
    .end local v1    # "currentRequest":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method private getContactsContentValues(Lcom/sec/internal/ims/scab/Contact;Ljava/lang/String;J)Landroid/content/ContentValues;
    .locals 3
    .param p1, "contact"    # Lcom/sec/internal/ims/scab/Contact;
    .param p2, "businessLineNumber"    # Ljava/lang/String;
    .param p3, "rowId"    # J

    .line 929
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 930
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "notify_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 931
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 932
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    const-string/jumbo v2, "xdm_contact_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 934
    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 935
    const-string v1, "msisdn"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 939
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 940
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mDisplayName:Ljava/lang/String;

    const-string v2, "display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 942
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 943
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGivenName:Ljava/lang/String;

    const-string v2, "given_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 945
    :cond_3
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 946
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mFamilyName:Ljava/lang/String;

    const-string v2, "family_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 948
    :cond_4
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    if-eqz v1, :cond_5

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 949
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mMiddleName:Ljava/lang/String;

    const-string v2, "middle_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 951
    :cond_5
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 952
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mTitle:Ljava/lang/String;

    const-string/jumbo v2, "prefix"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 954
    :cond_6
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    .line 955
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact;->mGenerationId:Ljava/lang/String;

    const-string/jumbo v2, "suffix"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 958
    :cond_7
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-lez v1, :cond_8

    .line 959
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "sync_action"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 960
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "sync_complete"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 963
    :cond_8
    return-object v0
.end method

.method private getEmailContentValues(Lcom/sec/internal/ims/scab/Contact$ContactEmail;J)Landroid/content/ContentValues;
    .locals 3
    .param p1, "email"    # Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    .param p2, "contactId"    # J

    .line 980
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 982
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "contact_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 983
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 984
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mUri:Ljava/lang/String;

    const-string v2, "address"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 986
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 987
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mType:Ljava/lang/String;

    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 990
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mLabel:Ljava/lang/String;

    const-string v2, "label"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 992
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 993
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactEmail;->mPref:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getPreference(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "preference"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 996
    :cond_3
    return-object v0
.end method

.method private getInitialBusinessRequestId()I
    .locals 6

    .line 727
    const/4 v0, -0x1

    .line 729
    .local v0, "id":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v2, "request_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string/jumbo v5, "request_id DESC"

    invoke-virtual {v1, v3, v4, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 732
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 733
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 734
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v2

    goto :goto_0

    .line 729
    :catchall_0
    move-exception v2

    .end local v0    # "id":I
    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 737
    .restart local v0    # "id":I
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    invoke-static {v4, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 739
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    if-gez v0, :cond_2

    .line 740
    const/4 v0, 0x0

    .line 742
    :cond_2
    const v1, 0x7fffffff

    if-ne v0, v1, :cond_3

    .line 743
    const/4 v0, 0x0

    .line 745
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getInitialBusinessRequestId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CABBufferDBAccessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    return v0
.end method

.method private getInitialConsumerRequestId()I
    .locals 6

    .line 146
    const/4 v0, -0x1

    .line 147
    .local v0, "id":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v2, "request_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string/jumbo v5, "request_id DESC"

    invoke-virtual {v1, v3, v4, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 150
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 151
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 152
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, v2

    goto :goto_0

    .line 147
    :catchall_0
    move-exception v2

    .end local v0    # "id":I
    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 155
    .restart local v0    # "id":I
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    invoke-static {v4, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 157
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    if-gez v0, :cond_2

    .line 158
    const/4 v0, 0x0

    .line 160
    :cond_2
    const v1, 0x7fffffff

    if-ne v0, v1, :cond_3

    .line 161
    const/4 v0, 0x0

    .line 163
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getInitialConsumerRequestId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CABBufferDBAccessor"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    return v0
.end method

.method private getOrganContentValues(Lcom/sec/internal/ims/scab/Contact$ContactOrg;J)Landroid/content/ContentValues;
    .locals 3
    .param p1, "organ"    # Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    .param p2, "contactId"    # J

    .line 1052
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1053
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "contact_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1054
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1055
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDisplayName:Ljava/lang/String;

    const-string v2, "display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1057
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1058
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mCompany:Ljava/lang/String;

    const-string v2, "entity"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1060
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1061
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mDepartment:Ljava/lang/String;

    const-string/jumbo v2, "unit"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1064
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactOrg;->mTitle:Ljava/lang/String;

    const-string/jumbo v2, "role"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1066
    :cond_3
    return-object v0
.end method

.method private getPhoneContentValues(Lcom/sec/internal/ims/scab/Contact$ContactNumber;J)Landroid/content/ContentValues;
    .locals 3
    .param p1, "phone"    # Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    .param p2, "contactId"    # J

    .line 1000
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1001
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "contact_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1002
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1003
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mNumber:Ljava/lang/String;

    const-string v2, "number"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1005
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 1006
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mLabel:Ljava/lang/String;

    const-string v2, "label"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1008
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1009
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mType:Ljava/lang/String;

    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    :cond_2
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mPref:Ljava/lang/String;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mPref:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1012
    iget-object v1, p1, Lcom/sec/internal/ims/scab/Contact$ContactNumber;->mPref:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getPreference(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "preference"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1014
    :cond_3
    return-object v0
.end method

.method private getPreference(Ljava/lang/String;)I
    .locals 4
    .param p1, "value"    # Ljava/lang/String;

    .line 967
    const/4 v0, 0x1

    .line 969
    .local v0, "val":I
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v1

    .line 970
    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    const/16 v1, 0x64

    if-le v0, v1, :cond_1

    .line 971
    :cond_0
    const/4 v0, 0x1

    .line 975
    :cond_1
    goto :goto_0

    .line 973
    :catch_0
    move-exception v1

    .line 974
    .local v1, "e":Ljava/lang/NumberFormatException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getPreference(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NumberFormatException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CABBufferDBAccessor"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :goto_0
    return v0
.end method

.method private insertConsumerContactRequest(Ljava/util/List;ZLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;I)I
    .locals 17
    .param p2, "useSameReqId"    # Z
    .param p3, "clientRequestId"    # Ljava/lang/String;
    .param p4, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p5, "status"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;",
            ">;Z",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;",
            "I)I"
        }
    .end annotation

    .line 416
    .local p1, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertConsumerContactRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "CABBufferDBAccessor"

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    const/4 v1, 0x0

    .line 418
    .local v1, "requestId":I
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 419
    .local v4, "rangeIt":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 420
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequestId()I

    move-result v1

    .line 423
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 424
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    .line 425
    .local v5, "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    if-eqz v5, :cond_2

    .line 426
    iget-wide v6, v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    .line 427
    .local v6, "id":J
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 428
    .local v8, "cv":Landroid/content/ContentValues;
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string/jumbo v10, "request_id"

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 429
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string/jumbo v11, "sync_action"

    invoke-virtual {v8, v11, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 430
    const-string v9, "client_uid"

    move-object/from16 v12, p3

    invoke-virtual {v8, v9, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    iget-wide v13, v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mLowId:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v13, "low_contact_id"

    invoke-virtual {v8, v13, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 432
    iget-wide v13, v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const-string v13, "high_contact_id"

    invoke-virtual {v8, v13, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 433
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v13, "complete"

    invoke-virtual {v8, v13, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 434
    iget-object v9, v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v9, v8}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertConsumerContactRequests(Landroid/content/ContentValues;)J

    move-result-wide v13

    .line 435
    .local v13, "rowId":J
    const-wide/16 v15, 0x0

    cmp-long v9, v13, v15

    if-lez v9, :cond_1

    .line 436
    :goto_1
    iget-wide v2, v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;->mHighId:J

    cmp-long v2, v6, v2

    if-gtz v2, :cond_1

    .line 437
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 438
    .local v2, "cvContacts":Landroid/content/ContentValues;
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v10, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 439
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string/jumbo v9, "raw_contact_id"

    invoke-virtual {v2, v9, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 440
    invoke-virtual/range {p4 .. p4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v11, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 441
    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v9, "sync_complete"

    invoke-virtual {v2, v9, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 442
    iget-object v3, v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertConsumerContacts(Landroid/content/ContentValues;)V

    .line 443
    const-wide/16 v15, 0x1

    add-long/2addr v6, v15

    .line 444
    .end local v2    # "cvContacts":Landroid/content/ContentValues;
    move-object/from16 v3, p1

    move-object/from16 v2, p4

    goto :goto_1

    .line 446
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    if-nez p2, :cond_3

    .line 447
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequestId()I

    move-result v1

    goto :goto_2

    .line 425
    .end local v6    # "id":J
    .end local v8    # "cv":Landroid/content/ContentValues;
    .end local v13    # "rowId":J
    :cond_2
    move-object/from16 v12, p3

    .line 450
    .end local v5    # "range":Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;
    :cond_3
    :goto_2
    move-object/from16 v3, p1

    move-object/from16 v2, p4

    goto/16 :goto_0

    .line 452
    :cond_4
    move-object/from16 v12, p3

    return v1
.end method

.method private updateDownloadingBusinessRequestsToIncomplete()V
    .locals 6

    .line 370
    const-string v0, "CABBufferDBAccessor"

    const-string/jumbo v1, "updateDownloadingBusinessRequestsToIncomplete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 372
    .local v1, "cv":Landroid/content/ContentValues;
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "complete"

    invoke-virtual {v1, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 373
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 375
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, v2

    .line 373
    const-string v2, "complete =?"

    invoke-virtual {v3, v1, v2, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateBusinessContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 376
    .local v2, "resultRequest":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "business requests updated to incomplete count: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    return-void
.end method

.method private updateUploadingConsumerRequestsToIncomplete()V
    .locals 15

    .line 339
    const-string v0, "CABBufferDBAccessor"

    const-string/jumbo v1, "updateUploadingConsumerRequestsToIncomplete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 340
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v2, "_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 343
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v6, v5, v7

    .line 340
    const/4 v6, 0x0

    const-string v9, "complete =?"

    invoke-virtual {v1, v3, v9, v5, v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 345
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 346
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "number of syncing consumer requests: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 348
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 349
    .local v9, "rowId":J
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 350
    .local v3, "cv":Landroid/content/ContentValues;
    const-string v5, "complete"

    invoke-virtual {v3, v5, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 351
    iget-object v5, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v11, "_id =?"

    new-array v12, v4, [Ljava/lang/String;

    .line 353
    invoke-static {v9, v10}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v7

    .line 351
    invoke-virtual {v5, v3, v11, v12}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateConsumerContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 354
    .local v5, "resultRequest":I
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "requests updated to incomplete count: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    invoke-virtual {v3}, Landroid/content/ContentValues;->clear()V

    .line 357
    const-string/jumbo v11, "sync_complete"

    invoke-virtual {v3, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 358
    iget-object v11, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v12, "request_id =?"

    new-array v13, v4, [Ljava/lang/String;

    .line 360
    invoke-static {v9, v10}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v14

    aput-object v14, v13, v7

    .line 358
    invoke-virtual {v11, v3, v12, v13}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateConsumerContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v11

    .line 361
    .local v11, "resultContacts":I
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "contacts updated to incomplete count: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 363
    nop

    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v5    # "resultRequest":I
    .end local v9    # "rowId":J
    .end local v11    # "resultContacts":I
    goto :goto_0

    .line 340
    :catchall_0
    move-exception v0

    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 365
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v1, :cond_1

    invoke-static {v6, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 367
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    return-void
.end method


# virtual methods
.method public addBusinessContacts(Ljava/util/List;I)V
    .locals 15
    .param p2, "reqId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/scab/Contact;",
            ">;I)V"
        }
    .end annotation

    .line 867
    .local p1, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/Contact;>;"
    move-object v7, p0

    const-string v8, "CABBufferDBAccessor"

    const-string v0, "AddBusinessContacts"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v9, v0

    .line 870
    .local v9, "contactRowIds":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v10, v0

    .line 871
    .local v10, "contactSet":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/scab/Contact;>;"
    move/from16 v11, p2

    invoke-virtual {p0, v11}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-result-object v12

    .line 872
    .local v12, "bsRequest":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    if-nez v12, :cond_0

    .line 873
    const-string v0, "null request, skip."

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 874
    return-void

    .line 877
    :cond_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/Contact;

    .line 878
    .local v1, "contact":Lcom/sec/internal/ims/scab/Contact;
    iget-object v2, v1, Lcom/sec/internal/ims/scab/Contact;->mRawContactId:Ljava/lang/String;

    invoke-interface {v10, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 879
    .end local v1    # "contact":Lcom/sec/internal/ims/scab/Contact;
    goto :goto_0

    .line 881
    :cond_1
    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    iget-object v2, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mAction:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    iget-object v3, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    iget v4, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mXDMAction:I

    iget-wide v5, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRowId:J

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->checkPendingBusinessContacts(Ljava/util/Set;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;IJ)V

    .line 883
    iget-object v0, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    if-eqz v0, :cond_6

    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 884
    invoke-interface {v10}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 885
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/scab/Contact;

    .line 886
    .restart local v1    # "contact":Lcom/sec/internal/ims/scab/Contact;
    iget-object v2, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mMSISDN:Ljava/lang/String;

    iget-wide v3, v12, Lcom/sec/internal/ims/scab/CABBusinessRequest;->mRowId:J

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getContactsContentValues(Lcom/sec/internal/ims/scab/Contact;Ljava/lang/String;J)Landroid/content/ContentValues;

    move-result-object v2

    .line 888
    .local v2, "contactCV":Landroid/content/ContentValues;
    invoke-virtual {v2}, Landroid/content/ContentValues;->size()I

    move-result v3

    if-lez v3, :cond_5

    .line 889
    iget-object v3, v7, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertBusinessContacts(Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 890
    .local v3, "id":J
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inserted contact, row id: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 891
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_5

    .line 892
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v9, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 893
    iget-object v5, v1, Lcom/sec/internal/ims/scab/Contact;->mContactEmails:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/scab/Contact$ContactEmail;

    .line 894
    .local v6, "email":Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    iget-object v13, v7, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-direct {p0, v6, v3, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getEmailContentValues(Lcom/sec/internal/ims/scab/Contact$ContactEmail;J)Landroid/content/ContentValues;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertEmails(Landroid/content/ContentValues;)V

    .line 895
    .end local v6    # "email":Lcom/sec/internal/ims/scab/Contact$ContactEmail;
    goto :goto_2

    .line 896
    :cond_2
    iget-object v5, v1, Lcom/sec/internal/ims/scab/Contact;->mContactNumbers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/scab/Contact$ContactNumber;

    .line 897
    .local v6, "phone":Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    iget-object v13, v7, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-direct {p0, v6, v3, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getPhoneContentValues(Lcom/sec/internal/ims/scab/Contact$ContactNumber;J)Landroid/content/ContentValues;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertPhones(Landroid/content/ContentValues;)V

    .line 898
    .end local v6    # "phone":Lcom/sec/internal/ims/scab/Contact$ContactNumber;
    goto :goto_3

    .line 899
    :cond_3
    iget-object v5, v1, Lcom/sec/internal/ims/scab/Contact;->mAddresses:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/scab/Contact$Address;

    .line 900
    .local v6, "address":Lcom/sec/internal/ims/scab/Contact$Address;
    iget-object v13, v7, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-direct {p0, v6, v3, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getAddressContentValues(Lcom/sec/internal/ims/scab/Contact$Address;J)Landroid/content/ContentValues;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertAddresses(Landroid/content/ContentValues;)V

    .line 901
    .end local v6    # "address":Lcom/sec/internal/ims/scab/Contact$Address;
    goto :goto_4

    .line 902
    :cond_4
    iget-object v5, v1, Lcom/sec/internal/ims/scab/Contact;->mContactOrgDetails:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/scab/Contact$ContactOrg;

    .line 903
    .local v6, "org":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    iget-object v13, v7, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-direct {p0, v6, v3, v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getOrganContentValues(Lcom/sec/internal/ims/scab/Contact$ContactOrg;J)Landroid/content/ContentValues;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertOrgans(Landroid/content/ContentValues;)V

    .line 904
    .end local v6    # "org":Lcom/sec/internal/ims/scab/Contact$ContactOrg;
    goto :goto_5

    .line 907
    .end local v1    # "contact":Lcom/sec/internal/ims/scab/Contact;
    .end local v2    # "contactCV":Landroid/content/ContentValues;
    .end local v3    # "id":J
    :cond_5
    goto/16 :goto_1

    .line 910
    :cond_6
    return-void
.end method

.method public addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;)I
    .locals 8
    .param p1, "businessLineNumber"    # Ljava/lang/String;
    .param p2, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p3, "xdmAction"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;
    .param p4, "xui"    # Ljava/lang/String;
    .param p5, "fileName"    # Ljava/lang/String;

    .line 711
    const/4 v6, -0x1

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public addBusinessRequest(Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)I
    .locals 7
    .param p1, "businessLineNumber"    # Ljava/lang/String;
    .param p2, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p3, "xdmAction"    # Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;
    .param p4, "xui"    # Ljava/lang/String;
    .param p5, "fileName"    # Ljava/lang/String;
    .param p6, "contactPosition"    # I
    .param p7, "xdmContactId"    # Ljava/lang/String;

    .line 683
    sget-object v0, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    .line 684
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addBusinessRequest(): XDMAction.FULL, first delete all requests for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CABBufferDBAccessor"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    aput-object p1, v2, v1

    const-string v3, "msisdn =?"

    invoke-virtual {v0, v3, v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContactRequests(Ljava/lang/String;[Ljava/lang/String;)V

    .line 690
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 691
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getBusinessRequestId()I

    move-result v2

    .line 692
    .local v2, "reqId":I
    invoke-virtual {p2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "sync_action"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 693
    invoke-virtual {p3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "xdm_action"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 694
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v3, "complete"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 695
    const-string v1, "msisdn"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 696
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v3, "request_id"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 697
    const-string v1, "impu"

    invoke-virtual {v0, v1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    const-string v1, "file_name"

    invoke-virtual {v0, v1, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 699
    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ADD:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    if-eq p3, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->DELETE:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    if-eq p3, v1, :cond_1

    sget-object v1, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->MODIFY:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    if-ne p3, v1, :cond_2

    .line 701
    :cond_1
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v3, "xdm_position"

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 702
    const-string/jumbo v1, "xdm_contact_id"

    invoke-virtual {v0, v1, p7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertBusinessContactRequest(Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 706
    .local v3, "rowId":J
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    const/4 v1, -0x1

    :goto_0
    return v1
.end method

.method public addConsumerContacts(Ljava/util/List;Ljava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Z)V
    .locals 8
    .param p2, "clientRequestId"    # Ljava/lang/String;
    .param p3, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p4, "splitOnebyOne"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;",
            "Z)V"
        }
    .end annotation

    .line 489
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AddConsumberContacts for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", split: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    invoke-direct {p0, p1, p4, p3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->checkPendingConsumerContacts(Ljava/util/List;ZLcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;)Ljava/util/List;

    move-result-object v0

    .line 494
    .local v0, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v0

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->insertConsumerContactRequest(Ljava/util/List;ZLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;I)I

    .line 496
    return-void
.end method

.method public addConsumerContactsForFullUpload(Ljava/util/List;Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;
    .locals 12
    .param p2, "clientRequestId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;"
        }
    .end annotation

    .line 458
    .local p1, "contactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addConsumerContactsForFullUpload for request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->checkPendingConsumerContacts(Ljava/util/List;ZLcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;)Ljava/util/List;

    move-result-object v0

    .line 461
    .local v0, "ranges":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;"
    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABConsumerRequest;->adjustMaxRange(Ljava/util/List;)Landroid/util/SparseArray;

    move-result-object v3

    .line 463
    .local v3, "adjustedRanges":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/util/List<Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;>;>;"
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/util/List;

    sget-object v9, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v7, 0x1

    const/4 v10, 0x1

    move-object v5, p0

    move-object v8, p2

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->insertConsumerContactRequest(Ljava/util/List;ZLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;I)I

    move-result v4

    .line 466
    .local v4, "maxRangesRequestId":I
    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/List;

    sget-object v10, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    const/4 v8, 0x0

    const/4 v11, 0x0

    move-object v6, p0

    move-object v9, p2

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->insertConsumerContactRequest(Ljava/util/List;ZLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;I)I

    .line 468
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "requestId of max size contacts: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 469
    new-instance v1, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {v1, v4, v2}, Lcom/sec/internal/ims/scab/CABConsumerRequest$MaxUploadRequest;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method public addConsumerContactsForFullUpload(ILjava/lang/String;)V
    .locals 3
    .param p1, "requestId"    # I
    .param p2, "clientRequestId"    # Ljava/lang/String;

    .line 475
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "addConsumerContactsForFullUpload for requestId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", clientReqId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    invoke-virtual {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->cleanupConsumerTable()V

    .line 479
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 480
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "request_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 481
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "sync_action"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 482
    const-string v1, "client_uid"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "complete"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 484
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertConsumerContactRequests(Landroid/content/ContentValues;)J

    .line 485
    return-void
.end method

.method public cleanAllBufferDB()V
    .locals 2

    .line 506
    const-string v0, "CABBufferDBAccessor"

    const-string v1, "cleanAllBufferDB"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->cleanAllBufferDB()V

    .line 508
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 509
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBusinessRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 510
    return-void
.end method

.method public cleanConsumerRequest(I)V
    .locals 11
    .param p1, "requestId"    # I

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cleanConsumerRequest: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequestRowIds(I)Ljava/util/Set;

    move-result-object v0

    .line 263
    .local v0, "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const-string/jumbo v5, "request_id =?"

    const/4 v6, 0x0

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 264
    .local v7, "rowId":J
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 265
    .local v3, "cvContacts":Landroid/content/ContentValues;
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string/jumbo v10, "sync_complete"

    invoke-virtual {v3, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 266
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "updating contact for request rowId: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object v9, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v4, v4, [Ljava/lang/String;

    .line 269
    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v4, v6

    .line 267
    invoke-virtual {v9, v3, v5, v4}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateConsumerContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 270
    .end local v3    # "cvContacts":Landroid/content/ContentValues;
    .end local v7    # "rowId":J
    goto :goto_0

    .line 271
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v3, v4, [Ljava/lang/String;

    int-to-long v7, p1

    .line 273
    invoke-static {v7, v8}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v6

    .line 271
    invoke-virtual {v2, v5, v3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactRequests(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 274
    .local v2, "resultRequests":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "consumer request deleted count: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    return-void
.end method

.method public cleanupConsumerTable()V
    .locals 2

    .line 499
    const-string v0, "CABBufferDBAccessor"

    const-string v1, "cleanupConsumerTable()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContacts(Ljava/lang/String;[Ljava/lang/String;)I

    .line 501
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v0, v1, v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactRequests(Ljava/lang/String;[Ljava/lang/String;)I

    .line 502
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mConsumerRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 503
    return-void
.end method

.method public cleanupDuplicate(ILcom/sec/internal/ims/scab/CABServiceModule$Operation;)V
    .locals 25
    .param p1, "requestId"    # I
    .param p2, "operation"    # Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    .line 513
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cleanupDuplicate(): reqId: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", operation: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "CABBufferDBAccessor"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 514
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequestRowIds(I)Ljava/util/Set;

    move-result-object v5

    .line 516
    .local v5, "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    .line 517
    .local v6, "rowId":J
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "cleanupDuplicate(): rowId: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    iget-object v8, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v9, "sync_complete"

    const-string/jumbo v10, "sync_action"

    const-string/jumbo v11, "raw_contact_id"

    const-string v12, "_id"

    filled-new-array {v12, v11, v10, v9}, [Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/String;

    .line 524
    invoke-static {v6, v7}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    aput-object v16, v15, v17

    .line 518
    const/4 v14, 0x0

    move-object/from16 v18, v0

    const-string/jumbo v0, "request_id ==?"

    invoke-virtual {v8, v13, v0, v15, v14}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 526
    .local v8, "cr":Landroid/database/Cursor;
    if-eqz v8, :cond_6

    .line 527
    :goto_1
    :try_start_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 528
    nop

    .line 529
    invoke-interface {v8, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 528
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v19

    move-wide/from16 v21, v19

    .line 530
    .local v21, "curRowId":J
    nop

    .line 531
    invoke-interface {v8, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 530
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 533
    .local v13, "curRawContactId":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    filled-new-array {v12, v11, v10, v9}, [Ljava/lang/String;

    move-result-object v15

    const-string/jumbo v14, "raw_contact_id ==? AND sync_complete ==?"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v13, v3, v17

    .line 541
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v20

    const/16 v16, 0x1

    aput-object v20, v3, v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 533
    move-object/from16 v20, v5

    const/4 v5, 0x0

    .end local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .local v20, "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    :try_start_1
    invoke-virtual {v0, v15, v14, v3, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move-object v3, v0

    .line 542
    .local v3, "pending":Landroid/database/Cursor;
    if-eqz v3, :cond_2

    .line 543
    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 544
    nop

    .line 545
    invoke-interface {v3, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 544
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 546
    .local v14, "pendingRowId":J
    nop

    .line 547
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 546
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v0

    .line 548
    .local v0, "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-wide/from16 v23, v6

    .end local v6    # "rowId":J
    .local v23, "rowId":J
    :try_start_3
    const-string v6, "Find duplicates for rowId: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-wide/from16 v6, v21

    .end local v21    # "curRowId":J
    .local v6, "curRowId":J
    :try_start_4
    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-object/from16 v21, v9

    const-string v9, ", rawId: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", pendingRowId: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", action: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    sget-object v5, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->PARTIAL_PUT_ADD:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v9, "Delete rowId: "

    if-ne v2, v5, :cond_0

    :try_start_5
    sget-object v5, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v0, v5, :cond_0

    .line 553
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 555
    iget-object v5, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactsByRowId(J)V

    .line 556
    iget-object v5, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v5, v14, v15}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactsByRowId(J)V

    goto :goto_3

    .line 557
    :cond_0
    sget-object v5, Lcom/sec/internal/ims/scab/CABServiceModule$Operation;->DELETE:Lcom/sec/internal/ims/scab/CABServiceModule$Operation;

    if-ne v2, v5, :cond_3

    sget-object v5, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    if-ne v0, v5, :cond_3

    .line 559
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    iget-object v5, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactsByRowId(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_3

    .line 533
    .end local v0    # "actionPending":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v14    # "pendingRowId":J
    :catchall_0
    move-exception v0

    move-object v4, v0

    goto :goto_2

    .end local v6    # "curRowId":J
    .restart local v21    # "curRowId":J
    :catchall_1
    move-exception v0

    move-wide/from16 v6, v21

    move-object v4, v0

    .end local v21    # "curRowId":J
    .restart local v6    # "curRowId":J
    goto :goto_2

    .line 543
    .end local v23    # "rowId":J
    .local v6, "rowId":J
    .restart local v21    # "curRowId":J
    :cond_1
    move-wide/from16 v23, v6

    move-wide/from16 v6, v21

    move-object/from16 v21, v9

    .end local v21    # "curRowId":J
    .local v6, "curRowId":J
    .restart local v23    # "rowId":J
    goto :goto_3

    .line 533
    .end local v23    # "rowId":J
    .local v6, "rowId":J
    .restart local v21    # "curRowId":J
    :catchall_2
    move-exception v0

    move-wide/from16 v23, v6

    move-wide/from16 v6, v21

    move-object v4, v0

    .end local v3    # "pending":Landroid/database/Cursor;
    .end local v6    # "rowId":J
    .end local v8    # "cr":Landroid/database/Cursor;
    .end local v13    # "curRawContactId":Ljava/lang/String;
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v21    # "curRowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "requestId":I
    .end local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :goto_2
    :try_start_6
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 566
    .restart local v3    # "pending":Landroid/database/Cursor;
    .local v6, "curRowId":J
    .restart local v8    # "cr":Landroid/database/Cursor;
    .restart local v13    # "curRawContactId":Ljava/lang/String;
    .restart local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v23    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "requestId":I
    .restart local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :catchall_3
    move-exception v0

    move-object v5, v0

    :try_start_7
    invoke-static {v4, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v8    # "cr":Landroid/database/Cursor;
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v23    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "requestId":I
    .end local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    throw v5

    .line 542
    .local v6, "rowId":J
    .restart local v8    # "cr":Landroid/database/Cursor;
    .restart local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v21    # "curRowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "requestId":I
    .restart local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :cond_2
    move-wide/from16 v23, v6

    move-wide/from16 v6, v21

    move-object/from16 v21, v9

    .line 566
    .end local v21    # "curRowId":J
    .local v6, "curRowId":J
    .restart local v23    # "rowId":J
    :cond_3
    :goto_3
    if-eqz v3, :cond_4

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_4

    .line 518
    .end local v3    # "pending":Landroid/database/Cursor;
    .end local v6    # "curRowId":J
    .end local v13    # "curRawContactId":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v3, v0

    goto :goto_5

    .line 567
    :cond_4
    :goto_4
    move/from16 v3, p1

    move-object/from16 v5, v20

    move-object/from16 v9, v21

    move-wide/from16 v6, v23

    const/4 v14, 0x0

    goto/16 :goto_1

    .line 518
    .end local v23    # "rowId":J
    .local v6, "rowId":J
    :catchall_5
    move-exception v0

    move-wide/from16 v23, v6

    move-object v3, v0

    .end local v6    # "rowId":J
    .restart local v23    # "rowId":J
    goto :goto_5

    .line 527
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v23    # "rowId":J
    .restart local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v6    # "rowId":J
    :cond_5
    move-object/from16 v20, v5

    move-wide/from16 v23, v6

    .end local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v6    # "rowId":J
    .restart local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v23    # "rowId":J
    goto :goto_6

    .line 518
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v23    # "rowId":J
    .restart local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v6    # "rowId":J
    :catchall_6
    move-exception v0

    move-object/from16 v20, v5

    move-wide/from16 v23, v6

    move-object v3, v0

    .end local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v6    # "rowId":J
    .end local v8    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "requestId":I
    .end local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :goto_5
    :try_start_8
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 569
    .restart local v8    # "cr":Landroid/database/Cursor;
    .restart local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v23    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "requestId":I
    .restart local p2    # "operation":Lcom/sec/internal/ims/scab/CABServiceModule$Operation;
    :catchall_7
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v8}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    .line 526
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v23    # "rowId":J
    .restart local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v6    # "rowId":J
    :cond_6
    move-object/from16 v20, v5

    move-wide/from16 v23, v6

    .line 569
    .end local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .end local v6    # "rowId":J
    .restart local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v23    # "rowId":J
    :goto_6
    if-eqz v8, :cond_7

    const/4 v0, 0x0

    invoke-static {v0, v8}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 570
    .end local v8    # "cr":Landroid/database/Cursor;
    .end local v23    # "rowId":J
    :cond_7
    move/from16 v3, p1

    move-object/from16 v0, v18

    move-object/from16 v5, v20

    goto/16 :goto_0

    .line 571
    .end local v20    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    .restart local v5    # "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    :cond_8
    return-void
.end method

.method public completeConsumerRequestByRowId(J)V
    .locals 6
    .param p1, "rowId"    # J

    .line 298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "completeConsumerRequestByRowId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleting contact for request row id:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    .line 303
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 301
    const-string/jumbo v4, "request_id =?"

    invoke-virtual {v0, v4, v3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContacts(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 304
    .local v0, "resultContacts":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "contacts deleted count: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v2, v2, [Ljava/lang/String;

    .line 308
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v5

    .line 306
    const-string v4, "_id =?"

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteConsumerContactRequests(Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 309
    .local v2, "resultRequests":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "consumer request deleted count: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    return-void
.end method

.method public getBusinessRequest(I)Lcom/sec/internal/ims/scab/CABBusinessRequest;
    .locals 13
    .param p1, "reqId"    # I

    .line 781
    const/4 v0, 0x0

    .line 782
    .local v0, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v2, "xdm_contact_id"

    const-string v3, "impu"

    const-string v4, "file_name"

    const-string/jumbo v5, "xdm_action"

    const-string/jumbo v6, "xdm_position"

    const-string v7, "msisdn"

    const-string v8, "_id"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    .line 788
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 782
    const-string/jumbo v4, "request_id =?"

    const-string v5, "_id DESC"

    invoke-virtual {v1, v2, v4, v3, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 791
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 792
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 793
    const-string v2, "_id"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    .line 794
    .local v5, "rowId":J
    const-string v2, "msisdn"

    .line 795
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 794
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 796
    .local v7, "msisdn":Ljava/lang/String;
    const-string v2, "file_name"

    .line 797
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 796
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 798
    .local v10, "fileName":Ljava/lang/String;
    const-string v2, "impu"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 799
    .local v9, "impu":Ljava/lang/String;
    const-string/jumbo v2, "xdm_position"

    .line 800
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 799
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 801
    .local v11, "xdmContactPosition":I
    const-string/jumbo v2, "xdm_contact_id"

    .line 802
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 801
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 803
    .local v12, "xdmContactId":Ljava/lang/String;
    const-string/jumbo v2, "xdm_action"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 804
    .local v8, "xdmAction":I
    new-instance v2, Lcom/sec/internal/ims/scab/CABBusinessRequest;

    move-object v3, v2

    move v4, p1

    invoke-direct/range {v3 .. v12}, Lcom/sec/internal/ims/scab/CABBusinessRequest;-><init>(IJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_0

    .line 782
    .end local v5    # "rowId":J
    .end local v7    # "msisdn":Ljava/lang/String;
    .end local v8    # "xdmAction":I
    .end local v9    # "impu":Ljava/lang/String;
    .end local v10    # "fileName":Ljava/lang/String;
    .end local v11    # "xdmContactPosition":I
    .end local v12    # "xdmContactId":Ljava/lang/String;
    :catchall_0
    move-exception v2

    .end local v0    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "reqId":I
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 808
    .restart local v0    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "reqId":I
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 810
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public getBusinessRequestRowId(I)J
    .locals 8
    .param p1, "reqId"    # I

    .line 764
    const-wide/16 v0, -0x1

    .line 765
    .local v0, "rowId":J
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v3, "_id"

    const-string v4, "msisdn"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    .line 768
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 765
    const/4 v6, 0x0

    const-string/jumbo v7, "request_id =?"

    invoke-virtual {v2, v4, v7, v5, v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 770
    .local v2, "request":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 771
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 772
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v0, v3

    goto :goto_0

    .line 765
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "request":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "reqId":I
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 775
    .restart local v0    # "rowId":J
    .restart local v2    # "request":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "reqId":I
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    invoke-static {v6, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 777
    .end local v2    # "request":Landroid/database/Cursor;
    :cond_1
    return-wide v0
.end method

.method public getConsumerContactIds(J)Ljava/util/List;
    .locals 7
    .param p1, "rowId"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 380
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 381
    .local v0, "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v2, "raw_contact_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    .line 384
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 381
    const/4 v5, 0x0

    const-string/jumbo v6, "request_id ==?"

    invoke-virtual {v1, v3, v6, v4, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 385
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    .line 386
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 387
    nop

    .line 388
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 387
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 389
    .local v3, "rawContactId":Ljava/lang/String;
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 390
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 392
    .end local v3    # "rawContactId":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 381
    :catchall_0
    move-exception v2

    .end local v0    # "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "rowId":J
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 394
    .restart local v0    # "rawContactIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "rowId":J
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v5, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 396
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_2
    return-object v0
.end method

.method public getConsumerRequest(I)Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .locals 14
    .param p1, "reqId"    # I

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getConsumerRequest for reqId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    const/4 v0, 0x0

    .line 171
    .local v0, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v2, "high_contact_id"

    const-string v3, "low_contact_id"

    const-string/jumbo v4, "sync_action"

    const-string v5, "_id"

    filled-new-array {v5, v4, v3, v2}, [Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    .line 177
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 171
    const-string/jumbo v8, "request_id =?"

    const-string v9, "_id DESC"

    invoke-virtual {v1, v6, v8, v7, v9}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 178
    .local v1, "cr":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    .line 179
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 180
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    .line 181
    .local v10, "rowId":J
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 182
    .local v4, "action":I
    nop

    .line 183
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 182
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 184
    .local v3, "lowId":Ljava/lang/Long;
    nop

    .line 185
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 184
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 186
    .local v2, "highId":Ljava/lang/Long;
    if-eqz v3, :cond_0

    if-eqz v2, :cond_0

    .line 187
    new-instance v5, Lcom/sec/internal/ims/scab/CABConsumerRequest;

    new-instance v8, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-direct {v8, v6, v7, v12, v13}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    .line 188
    invoke-static {v4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v9

    move-object v6, v5

    move v7, p1

    invoke-direct/range {v6 .. v11}, Lcom/sec/internal/ims/scab/CABConsumerRequest;-><init>(ILcom/sec/internal/ims/scab/CABConsumerRequest$Range;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v5

    goto :goto_0

    .line 171
    .end local v2    # "highId":Ljava/lang/Long;
    .end local v3    # "lowId":Ljava/lang/Long;
    .end local v4    # "action":I
    .end local v10    # "rowId":J
    :catchall_0
    move-exception v2

    .end local v0    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .end local v1    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "reqId":I
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 192
    .restart local v0    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .restart local v1    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "reqId":I
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 194
    .end local v1    # "cr":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public getNextPendingConsumerRequest()Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .locals 18

    .line 71
    const-string v0, "CABBufferDBAccessor"

    const/4 v1, 0x0

    .line 73
    .local v1, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    move-object/from16 v2, p0

    iget-object v3, v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v4, "high_contact_id"

    const-string v5, "low_contact_id"

    const-string/jumbo v6, "sync_action"

    const-string/jumbo v7, "request_id"

    const-string v8, "_id"

    filled-new-array {v8, v7, v6, v5, v4}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/String;

    .line 79
    const/4 v11, 0x0

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v10, v11

    .line 73
    const/4 v11, 0x0

    const-string v12, "complete =?"

    invoke-virtual {v3, v9, v12, v10, v11}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 80
    .local v3, "cr":Landroid/database/Cursor;
    :try_start_0
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Pending requests size:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v3, :cond_0

    const-string v10, "null"

    goto :goto_0

    :cond_0
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    :goto_0
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    if-eqz v3, :cond_1

    .line 82
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 83
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 84
    .local v16, "rowId":J
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    .line 85
    .local v7, "reqId":I
    nop

    .line 86
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 85
    invoke-static {v6}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->fromValue(I)Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    move-result-object v15

    .line 87
    .local v15, "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    nop

    .line 88
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 87
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 89
    .local v5, "lowId":Ljava/lang/Long;
    nop

    .line 90
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 89
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    .line 91
    .local v4, "highId":Ljava/lang/Long;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "reqId:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ", lowId:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ", highId:"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    if-eqz v5, :cond_1

    if-eqz v4, :cond_1

    .line 93
    new-instance v6, Lcom/sec/internal/ims/scab/CABConsumerRequest;

    new-instance v14, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    invoke-direct {v14, v8, v9, v12, v13}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    move-object v12, v6

    move v13, v7

    invoke-direct/range {v12 .. v17}, Lcom/sec/internal/ims/scab/CABConsumerRequest;-><init>(ILcom/sec/internal/ims/scab/CABConsumerRequest$Range;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;J)V

    move-object v1, v6

    .line 95
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "retrieve request: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    .end local v4    # "highId":Ljava/lang/Long;
    .end local v5    # "lowId":Ljava/lang/Long;
    .end local v7    # "reqId":I
    .end local v15    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local v16    # "rowId":J
    :cond_1
    if-eqz v3, :cond_2

    invoke-static {v11, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 101
    .end local v3    # "cr":Landroid/database/Cursor;
    :cond_2
    return-object v1

    .line 73
    .restart local v3    # "cr":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v4, v1

    move-object v1, v0

    .end local v1    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .end local v3    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 99
    .restart local v3    # "cr":Landroid/database/Cursor;
    .local v4, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :catchall_1
    move-exception v0

    move-object v5, v0

    if-eqz v3, :cond_3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v5
.end method

.method public getPendingConsumerRequest(Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;)Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .locals 17
    .param p1, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p2, "clientUid"    # Ljava/lang/String;

    .line 105
    move-object/from16 v1, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPendingConsumerRequest for action:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " for "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v9, "CABBufferDBAccessor"

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    const/4 v0, 0x0

    if-nez v1, :cond_0

    .line 107
    const-string v3, "null client uid."

    invoke-static {v9, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    return-object v0

    .line 111
    :cond_0
    const/4 v10, 0x0

    .line 112
    .local v10, "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    move-object/from16 v11, p0

    iget-object v3, v11, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v4, "high_contact_id"

    const-string v5, "low_contact_id"

    const-string/jumbo v6, "request_id"

    const-string v7, "_id"

    filled-new-array {v7, v6, v5, v4}, [Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x3

    new-array v12, v12, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v1, v12, v13

    const/4 v14, 0x1

    .line 120
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v12, v14

    const/4 v14, 0x2

    .line 121
    invoke-static {v13}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v14

    .line 112
    const-string v13, "client_uid =? AND sync_action =? AND complete =?"

    invoke-virtual {v3, v8, v13, v12, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v12

    .line 122
    .local v12, "cr":Landroid/database/Cursor;
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Pending requests size:"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v12, :cond_1

    const-string v8, "null"

    goto :goto_0

    :cond_1
    invoke-interface {v12}, Landroid/database/Cursor;->getCount()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :goto_0
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    if-eqz v12, :cond_2

    .line 124
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 125
    invoke-interface {v12, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v12, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 126
    .local v7, "rowId":J
    invoke-interface {v12, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v12, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    move v13, v3

    .line 127
    .local v13, "reqId":I
    nop

    .line 128
    invoke-interface {v12, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 127
    invoke-interface {v12, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v14, v3

    .line 129
    .local v14, "lowId":Ljava/lang/Long;
    nop

    .line 130
    invoke-interface {v12, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 129
    invoke-interface {v12, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object v15, v3

    .line 131
    .local v15, "highId":Ljava/lang/Long;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "reqId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", lowId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", highId:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    if-eqz v14, :cond_2

    if-eqz v15, :cond_2

    .line 133
    new-instance v16, Lcom/sec/internal/ims/scab/CABConsumerRequest;

    new-instance v5, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-virtual {v15}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-direct {v5, v3, v4, v0, v1}, Lcom/sec/internal/ims/scab/CABConsumerRequest$Range;-><init>(JJ)V

    move-object/from16 v3, v16

    move v4, v13

    move-object/from16 v6, p1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/scab/CABConsumerRequest;-><init>(ILcom/sec/internal/ims/scab/CABConsumerRequest$Range;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;J)V

    move-object/from16 v10, v16

    .line 135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "retrieve request: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    .end local v7    # "rowId":J
    .end local v13    # "reqId":I
    .end local v14    # "lowId":Ljava/lang/Long;
    .end local v15    # "highId":Ljava/lang/Long;
    :cond_2
    if-eqz v12, :cond_3

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 141
    .end local v12    # "cr":Landroid/database/Cursor;
    :cond_3
    return-object v10

    .line 112
    .restart local v12    # "cr":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v10    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .end local v12    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .end local p2    # "clientUid":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 139
    .restart local v10    # "request":Lcom/sec/internal/ims/scab/CABConsumerRequest;
    .restart local v12    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "action":Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .restart local p2    # "clientUid":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v3, v0

    if-eqz v12, :cond_4

    invoke-static {v1, v12}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_4
    throw v3
.end method

.method public getUndownloadedContactsRequests(Ljava/lang/String;)Landroid/util/SparseArray;
    .locals 22
    .param p1, "msisdn"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/SparseArray<",
            "Lcom/sec/internal/ims/scab/CABBusinessRequest;",
            ">;"
        }
    .end annotation

    .line 814
    move-object/from16 v1, p0

    move-object/from16 v12, p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUndownloadedContactsRequests for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v13, "CABBufferDBAccessor"

    invoke-static {v13, v0}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    move-object v14, v0

    .line 817
    .local v14, "requests":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/scab/CABBusinessRequest;>;"
    iget-object v0, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v2, "request_id"

    const-string v3, "impu"

    const-string v4, "file_name"

    const-string/jumbo v5, "xdm_action"

    const-string/jumbo v6, "xdm_position"

    const-string/jumbo v7, "xdm_contact_id"

    const-string v8, "msisdn"

    const-string v9, "_id"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v2

    const/4 v15, 0x2

    new-array v3, v15, [Ljava/lang/String;

    const/16 v16, 0x0

    aput-object v12, v3, v16

    .line 826
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v17, 0x1

    aput-object v4, v3, v17

    .line 817
    const-string v4, "msisdn =? AND complete =?"

    const-string v5, "_id DESC"

    invoke-virtual {v0, v2, v4, v3, v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 828
    .local v7, "cr":Landroid/database/Cursor;
    if-eqz v7, :cond_2

    .line 829
    :goto_0
    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 830
    const-string v2, "_id"

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    .line 831
    .local v4, "rowId":J
    const-string v2, "file_name"

    .line 832
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 831
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 833
    .local v9, "fileName":Ljava/lang/String;
    const-string v2, "impu"

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 834
    .local v8, "impu":Ljava/lang/String;
    const-string/jumbo v2, "xdm_position"

    .line 835
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 834
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 836
    .local v10, "xdmContactPosition":I
    const-string/jumbo v2, "xdm_action"

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    move v6, v2

    .line 837
    .local v6, "xdmAction":I
    const-string/jumbo v2, "request_id"

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v7, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    move v3, v2

    .line 838
    .local v3, "reqId":I
    const-string/jumbo v2, "xdm_contact_id"

    .line 839
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 838
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 841
    .local v11, "xdmContactId":Ljava/lang/String;
    new-instance v18, Lcom/sec/internal/ims/scab/CABBusinessRequest;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v2, v18

    move/from16 v19, v3

    .end local v3    # "reqId":I
    .local v19, "reqId":I
    move/from16 v20, v6

    .end local v6    # "xdmAction":I
    .local v20, "xdmAction":I
    move-object/from16 v6, p1

    move-object/from16 v21, v7

    .end local v7    # "cr":Landroid/database/Cursor;
    .local v21, "cr":Landroid/database/Cursor;
    move/from16 v7, v20

    :try_start_1
    invoke-direct/range {v2 .. v11}, Lcom/sec/internal/ims/scab/CABBusinessRequest;-><init>(IJLjava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    move-object/from16 v2, v18

    .line 844
    .local v2, "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    sget-object v3, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->FULL:Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;

    invoke-virtual {v3}, Lcom/sec/internal/ims/scab/XDMPushNotification$XDMAction;->ordinal()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v6, "got request:"

    move/from16 v7, v20

    .end local v20    # "xdmAction":I
    .local v7, "xdmAction":I
    if-ne v7, v3, :cond_0

    .line 845
    :try_start_2
    invoke-virtual {v14}, Landroid/util/SparseArray;->clear()V

    .line 846
    iget-object v3, v1, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string v0, "msisdn =? AND complete =? AND _id !=?"

    const/4 v15, 0x3

    new-array v15, v15, [Ljava/lang/String;

    aput-object v12, v15, v16

    .line 850
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v17

    .line 851
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v16

    const/16 v20, 0x2

    aput-object v16, v15, v20

    .line 846
    invoke-virtual {v3, v0, v15}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteBusinessContactRequests(Ljava/lang/String;[Ljava/lang/String;)V

    .line 852
    move/from16 v0, v19

    .end local v19    # "reqId":I
    .local v0, "reqId":I
    invoke-virtual {v14, v0, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 853
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 854
    nop

    .line 860
    move-object/from16 v3, v21

    const/4 v6, 0x0

    .end local v21    # "cr":Landroid/database/Cursor;
    .local v3, "cr":Landroid/database/Cursor;
    invoke-static {v6, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 854
    return-object v14

    .line 856
    .end local v0    # "reqId":I
    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v19    # "reqId":I
    .restart local v21    # "cr":Landroid/database/Cursor;
    :cond_0
    move/from16 v20, v15

    move/from16 v0, v19

    move-object/from16 v3, v21

    .end local v19    # "reqId":I
    .end local v21    # "cr":Landroid/database/Cursor;
    .restart local v0    # "reqId":I
    .restart local v3    # "cr":Landroid/database/Cursor;
    :try_start_3
    invoke-virtual {v14, v0, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 857
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 858
    move-object v7, v3

    move/from16 v15, v20

    .end local v0    # "reqId":I
    .end local v2    # "request":Lcom/sec/internal/ims/scab/CABBusinessRequest;
    .end local v4    # "rowId":J
    .end local v7    # "xdmAction":I
    .end local v8    # "impu":Ljava/lang/String;
    .end local v9    # "fileName":Ljava/lang/String;
    .end local v10    # "xdmContactPosition":I
    .end local v11    # "xdmContactId":Ljava/lang/String;
    goto/16 :goto_0

    .line 817
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto :goto_1

    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v21    # "cr":Landroid/database/Cursor;
    :catchall_1
    move-exception v0

    move-object/from16 v3, v21

    move-object v2, v0

    .end local v21    # "cr":Landroid/database/Cursor;
    .restart local v3    # "cr":Landroid/database/Cursor;
    goto :goto_1

    .line 829
    .end local v3    # "cr":Landroid/database/Cursor;
    .local v7, "cr":Landroid/database/Cursor;
    :cond_1
    move-object v3, v7

    .end local v7    # "cr":Landroid/database/Cursor;
    .restart local v3    # "cr":Landroid/database/Cursor;
    goto :goto_2

    .line 817
    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v7    # "cr":Landroid/database/Cursor;
    :catchall_2
    move-exception v0

    move-object v3, v7

    move-object v2, v0

    .end local v7    # "cr":Landroid/database/Cursor;
    .end local v14    # "requests":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/scab/CABBusinessRequest;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    :goto_1
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 860
    .restart local v3    # "cr":Landroid/database/Cursor;
    .restart local v14    # "requests":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/sec/internal/ims/scab/CABBusinessRequest;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v4, v0

    invoke-static {v2, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    .line 828
    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v7    # "cr":Landroid/database/Cursor;
    :cond_2
    move-object v3, v7

    .line 860
    .end local v7    # "cr":Landroid/database/Cursor;
    .restart local v3    # "cr":Landroid/database/Cursor;
    :goto_2
    if-eqz v3, :cond_3

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 862
    .end local v3    # "cr":Landroid/database/Cursor;
    :cond_3
    return-object v14
.end method

.method public insertDeletedBusinessContact(JLjava/lang/String;Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;Ljava/lang/String;I)V
    .locals 3
    .param p1, "notifyId"    # J
    .param p3, "xdmContactId"    # Ljava/lang/String;
    .param p4, "action"    # Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;
    .param p5, "businessLineNumber"    # Ljava/lang/String;
    .param p6, "complete"    # I

    .line 716
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 717
    .local v0, "cv":Landroid/content/ContentValues;
    const-string/jumbo v1, "xdm_contact_id"

    invoke-virtual {v0, v1, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "notify_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 719
    const-string v1, "msisdn"

    invoke-virtual {v0, v1, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 720
    invoke-virtual {p4}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "sync_action"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 721
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "sync_complete"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 722
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertBusinessContacts(Landroid/content/ContentValues;)J

    .line 723
    return-void
.end method

.method public syncingInProgress()Z
    .locals 12

    .line 45
    const-string v0, "CABBufferDBAccessor"

    const/4 v1, 0x0

    .line 47
    .local v1, "retVal":Z
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const-string/jumbo v3, "request_id"

    const-string v4, "_id"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/String;

    .line 51
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    aput-object v6, v7, v8

    .line 47
    const/4 v6, 0x0

    const-string v8, "complete =?"

    invoke-virtual {v2, v5, v8, v7, v6}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 52
    .local v2, "cr":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    .line 53
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v5

    .line 54
    .local v5, "cnt":I
    if-lez v5, :cond_1

    .line 55
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Num of requests in syncing: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 57
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 58
    .local v7, "rowId":J
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 59
    .local v9, "reqId":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Syncing: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "-"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    nop

    .end local v7    # "rowId":J
    .end local v9    # "reqId":I
    goto :goto_0

    .line 61
    :cond_0
    const/4 v1, 0x1

    goto :goto_1

    .line 47
    .end local v5    # "cnt":I
    :catchall_0
    move-exception v0

    .end local v1    # "retVal":Z
    .end local v2    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 65
    .restart local v1    # "retVal":Z
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABBufferDBAccessor;
    :catchall_1
    move-exception v3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_1
    if-eqz v2, :cond_2

    invoke-static {v6, v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 67
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_2
    return v1
.end method

.method public updateBusinessRequestStatus(JI)V
    .locals 7
    .param p1, "reqRowId"    # J
    .param p3, "status"    # I

    .line 913
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "updateBusinessRequestStatus(): reqRowId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CABBufferDBAccessor"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 916
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "sync_complete"

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 917
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    .line 918
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    .line 917
    const-string v5, "notify_id =?"

    invoke-virtual {v2, v0, v5, v4}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateBusinessContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 919
    .local v2, "row":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "updated contact rows: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 920
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 921
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "complete"

    invoke-virtual {v0, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 922
    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v3, v3, [Ljava/lang/String;

    .line 923
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v6

    .line 922
    const-string v5, "_id =?"

    invoke-virtual {v4, v0, v5, v3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateBusinessContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    .line 924
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updated request rows: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 925
    return-void
.end method

.method public updateConsumerRequestStatus(II)V
    .locals 18
    .param p1, "requestId"    # I
    .param p2, "status"    # I

    .line 313
    move-object/from16 v0, p0

    move/from16 v1, p2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateConsumerRequestStatus: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " to status: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "CABBufferDBAccessor"

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 315
    .local v2, "cv":Landroid/content/ContentValues;
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "complete"

    invoke-virtual {v2, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 316
    iget-object v5, v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/String;

    .line 318
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 316
    const-string/jumbo v8, "request_id =?"

    invoke-virtual {v5, v2, v8, v7}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateConsumerContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v5

    .line 319
    .local v5, "resultRequest":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "request updated to status: "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", count: "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->getConsumerRequestRowIds(I)Ljava/util/Set;

    move-result-object v7

    .line 322
    .local v7, "ids":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Long;>;"
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    .line 323
    .local v12, "rowId":J
    new-instance v14, Landroid/content/ContentValues;

    invoke-direct {v14}, Landroid/content/ContentValues;-><init>()V

    .line 324
    .local v14, "cvContacts":Landroid/content/ContentValues;
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string/jumbo v9, "sync_complete"

    invoke-virtual {v14, v9, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 325
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "updating contact for request rowId: "

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    iget-object v9, v0, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->mBufferDB:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    new-array v15, v6, [Ljava/lang/String;

    .line 328
    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v17

    const/16 v16, 0x0

    aput-object v17, v15, v16

    .line 326
    invoke-virtual {v9, v14, v8, v15}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateConsumerContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v9

    .line 329
    .local v9, "resultContacts":I
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "contacts updated to status: "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    .end local v9    # "resultContacts":I
    .end local v12    # "rowId":J
    .end local v14    # "cvContacts":Landroid/content/ContentValues;
    move/from16 v9, v16

    const/4 v6, 0x1

    goto :goto_0

    .line 331
    :cond_0
    return-void
.end method

.method public updatePendingRequestsToIncomplete()V
    .locals 0

    .line 334
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateUploadingConsumerRequestsToIncomplete()V

    .line 335
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor;->updateDownloadingBusinessRequestsToIncomplete()V

    .line 336
    return-void
.end method
