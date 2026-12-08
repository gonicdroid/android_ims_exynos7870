.class public Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
.super Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;
.source "SmsScheduler.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

.field private final mMultiLineScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

.field private final mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 220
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

    .line 45
    const-class v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rule"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
    .param p3, "builder"    # Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;
    .param p4, "lineStatus"    # Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;
    .param p5, "deviceDataListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;
    .param p6, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;
    .param p7, "looper"    # Landroid/os/Looper;

    .line 56
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p5

    move-object v4, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    .line 57
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 58
    new-instance v0, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-direct {v0, p1, p6}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    .line 59
    iput-object p4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mMultiLineScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    .line 60
    const/4 v0, 0x3

    iput v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    .line 61
    return-void
.end method

.method private handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 16
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "downloadlist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 732
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "handleCloudNotifyChangedObj()"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    const/4 v3, 0x0

    .line 762
    .local v3, "mIsGoforwardSync":Z
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v10, v0

    .line 763
    .local v10, "summaryCs":Landroid/database/Cursor;
    :try_start_1
    iget-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    .line 764
    .local v11, "line":Ljava/lang/String;
    const/4 v0, 0x0

    if-eqz v10, :cond_1

    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 765
    const-string/jumbo v4, "syncaction"

    .line 766
    invoke-interface {v10, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 765
    invoke-interface {v10, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 767
    .local v4, "status":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 768
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "this is a deleted object"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 799
    :try_start_2
    invoke-static {v0, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1

    .line 769
    return-void

    .line 771
    :cond_0
    :try_start_3
    invoke-direct {v1, v10, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 772
    .end local v4    # "status":I
    move-object/from16 v14, p2

    goto/16 :goto_2

    .line 773
    :cond_1
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v5, 0x3

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventChangedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;I)J

    move-result-wide v6

    .line 775
    .local v6, "rowId":J
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mMultiLineScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;

    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->MESSAGE:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    invoke-virtual {v4, v11, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/MultiLineScheduler;->getLineInitSyncStatus(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)I

    move-result v4

    move v12, v4

    .line 777
    .local v12, "initSynStatuc":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "check initial sync status ::"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 778
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v4

    if-ne v12, v4, :cond_5

    .line 779
    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 780
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleCloudNotifyChangedObj: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    move-object v13, v4

    .line 783
    .local v13, "cs":Landroid/database/Cursor;
    if-eqz v13, :cond_2

    :try_start_4
    invoke-interface {v13}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 784
    invoke-virtual {v1, v13, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v14, p2

    goto :goto_0

    .line 781
    :catchall_0
    move-exception v0

    move-object/from16 v14, p2

    goto :goto_1

    .line 787
    :cond_2
    move-object/from16 v14, p2

    :try_start_5
    iget-object v15, v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v9, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v5, 0x7

    move-object v4, v9

    move v8, v3

    move-object v0, v9

    move-object v9, v11

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 791
    :goto_0
    if-eqz v13, :cond_6

    const/4 v0, 0x0

    :try_start_6
    invoke-static {v0, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_2

    .line 781
    :catchall_1
    move-exception v0

    :goto_1
    move-object v4, v0

    .end local v3    # "mIsGoforwardSync":Z
    .end local v6    # "rowId":J
    .end local v10    # "summaryCs":Landroid/database/Cursor;
    .end local v11    # "line":Ljava/lang/String;
    .end local v12    # "initSynStatuc":I
    .end local v13    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :try_start_7
    throw v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 791
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local v6    # "rowId":J
    .restart local v10    # "summaryCs":Landroid/database/Cursor;
    .restart local v11    # "line":Ljava/lang/String;
    .restart local v12    # "initSynStatuc":I
    .restart local v13    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catchall_2
    move-exception v0

    move-object v5, v0

    if-eqz v13, :cond_3

    :try_start_8
    invoke-static {v4, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "mIsGoforwardSync":Z
    .end local v10    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :cond_3
    throw v5

    .line 779
    .end local v13    # "cs":Landroid/database/Cursor;
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local v10    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :cond_4
    move-object/from16 v14, p2

    goto :goto_2

    .line 794
    :cond_5
    move-object/from16 v14, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "initial sync not complete yet, buffer the NMS events until initial sync is finished"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 799
    .end local v6    # "rowId":J
    .end local v11    # "line":Ljava/lang/String;
    .end local v12    # "initSynStatuc":I
    :cond_6
    :goto_2
    if-eqz v10, :cond_7

    const/4 v0, 0x0

    :try_start_9
    invoke-static {v0, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_0

    .line 801
    .end local v10    # "summaryCs":Landroid/database/Cursor;
    :cond_7
    goto :goto_5

    .line 762
    .restart local v10    # "summaryCs":Landroid/database/Cursor;
    :catchall_3
    move-exception v0

    goto :goto_3

    :catchall_4
    move-exception v0

    move-object/from16 v14, p2

    :goto_3
    move-object v4, v0

    .end local v3    # "mIsGoforwardSync":Z
    .end local v10    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :try_start_a
    throw v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 799
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local v10    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catchall_5
    move-exception v0

    move-object v5, v0

    if-eqz v10, :cond_8

    :try_start_b
    invoke-static {v4, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "mIsGoforwardSync":Z
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :cond_8
    throw v5
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_b} :catch_0

    .end local v10    # "summaryCs":Landroid/database/Cursor;
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object/from16 v14, p2

    .line 800
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_4
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "null pointer: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 802
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_5
    return-void
.end method

.method private handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 7
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 932
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyDeletedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 959
    const/4 v0, 0x0

    .line 960
    .local v0, "mIsGoforwardSync":Z
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 961
    .local v1, "summaryCs":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 962
    const-string/jumbo v3, "syncaction"

    .line 963
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 962
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 964
    .local v3, "status":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 965
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "this is a deleted object"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 995
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 966
    return-void

    .line 968
    :cond_0
    :try_start_1
    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 969
    .end local v3    # "status":I
    goto/16 :goto_1

    .line 970
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v4, 0x0

    invoke-virtual {v3, p1, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventDeletedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;I)J

    .line 972
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 973
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v3

    .line 975
    .local v3, "initSynStatuc":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "check initial sync status ::"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v4

    if-ne v3, v4, :cond_4

    .line 977
    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    if-eqz v4, :cond_5

    .line 978
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "handleCloudNotifyChangedObj: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 979
    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 981
    .local v4, "cs":Landroid/database/Cursor;
    if-eqz v4, :cond_2

    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 982
    invoke-virtual {p0, v4, p1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    goto :goto_0

    .line 985
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v6, "did not find buffer item to delete"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 987
    :goto_0
    if-eqz v4, :cond_5

    :try_start_3
    invoke-static {v2, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 979
    :catchall_0
    move-exception v2

    .end local v0    # "mIsGoforwardSync":Z
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local v3    # "initSynStatuc":I
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 987
    .restart local v0    # "mIsGoforwardSync":Z
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local v3    # "initSynStatuc":I
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v5

    if-eqz v4, :cond_3

    :try_start_5
    invoke-static {v2, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "mIsGoforwardSync":Z
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :cond_3
    throw v5

    .line 990
    .end local v4    # "cs":Landroid/database/Cursor;
    .restart local v0    # "mIsGoforwardSync":Z
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "initial sync not complete yet, buffer the NMS events until initial sync is finished"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 995
    .end local v3    # "initSynStatuc":I
    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 996
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    :cond_6
    return-void

    .line 960
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    :catchall_2
    move-exception v2

    .end local v0    # "mIsGoforwardSync":Z
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 995
    .restart local v0    # "mIsGoforwardSync":Z
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_3
    move-exception v3

    if-eqz v1, :cond_7

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_7
    throw v3
.end method

.method private handleDeviceLegacyUpdateParam(Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 4
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;
    .param p2, "isGoForwardSync"    # Z
    .param p3, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 533
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleDeviceLegacyUpdateParam: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    const/4 v0, 0x0

    .line 535
    .local v0, "cs":Landroid/database/Cursor;
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mTableindex:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_5

    .line 536
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mCorrelationTag:Ljava/lang/String;

    if-nez v1, :cond_0

    .line 537
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "handleDeviceLegacyUpdateParam, sms correlationTag is not available, ignore such events"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 540
    return-void

    .line 543
    :cond_0
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag:[I

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 565
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingRowId(J)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 566
    goto :goto_0

    .line 562
    :pswitch_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingRowId(J)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 563
    goto :goto_0

    .line 559
    :pswitch_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingRowId(J)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 560
    goto :goto_0

    .line 556
    :pswitch_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "handleDeviceLegacyUpdateParam no such actions for legacy sms"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 577
    if-eqz v0, :cond_1

    .line 578
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 557
    :cond_1
    return-void

    .line 552
    :pswitch_4
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mCorrelationTag:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mLine:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingCorrelationTagForEarlierNmsEvent(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 554
    goto :goto_0

    .line 549
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingRowId(J)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 550
    goto :goto_0

    .line 545
    :pswitch_6
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mCorrelationTag:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mLine:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchSMSBufferUsingCorrelationTagForEarlierNmsEvent(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 547
    nop

    .line 570
    :goto_0
    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 571
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleExistingBufferForDeviceLegacyUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 574
    :cond_2
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleNonExistingBufferForDeviceLegacyUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 577
    :goto_1
    if-eqz v0, :cond_3

    .line 578
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_3
    goto :goto_2

    .line 577
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_4

    .line 578
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_4
    throw v1

    .line 582
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "onUpdateFromDeviceLegacy: not a legacy DB update"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 584
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private onCrossObjectSearchSmsAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)V
    .locals 24
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p3, "line"    # Ljava/lang/String;
    .param p4, "mIsGoforwardSync"    # Z

    .line 882
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCrossObjectSearchSmsAvailableUsingCorrTag"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 884
    .local v12, "bufferDbid":J
    const-string v0, "date"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 885
    .local v14, "time":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    .line 886
    .local v7, "_id":J
    nop

    .line 887
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 886
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v1

    .line 888
    .local v1, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 889
    const-string/jumbo v6, "syncdirection"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 888
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v2

    .line 890
    .local v2, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v3, "body"

    invoke-interface {v10, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v10, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 891
    .local v5, "body":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v1

    .end local v1    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const-string v1, "handleCrossSearchObj find bufferDB: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " id: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " time: "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " body:"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    const-string v3, "_bufferdbid=?"

    .line 895
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x0

    aput-object v17, v4, v18

    .line 896
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v17, Landroid/content/ContentValues;

    invoke-direct/range {v17 .. v17}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v18, v17

    .line 897
    .local v18, "cv":Landroid/content/ContentValues;
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    move-object/from16 v19, v2

    .end local v2    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v19, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "lastmodseq"

    move-wide/from16 v20, v7

    move-object/from16 v8, v18

    .end local v7    # "_id":J
    .end local v18    # "cv":Landroid/content/ContentValues;
    .local v8, "cv":Landroid/content/ContentValues;
    .local v20, "_id":J
    invoke-virtual {v8, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 898
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 899
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 898
    const-string/jumbo v2, "res_url"

    invoke-virtual {v8, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 900
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    if-eqz v1, :cond_0

    .line 901
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 902
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 901
    const-string/jumbo v2, "parentfolder"

    invoke-virtual {v8, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 904
    :cond_0
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 905
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "path"

    invoke-virtual {v8, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 907
    :cond_1
    const-string/jumbo v1, "read"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/4 v7, 0x1

    if-ne v2, v7, :cond_2

    .line 908
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 909
    .end local v16    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v2, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-object/from16 v16, v2

    move-object/from16 v19, v7

    .line 911
    .end local v2    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v16    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 912
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 914
    :cond_3
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v2, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v10, v3

    move-object v11, v4

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    .local v11, "selectionArgsUpdate":[Ljava/lang/String;
    move-wide v3, v12

    move-object/from16 v17, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v17, "body":Ljava/lang/String;
    move-object/from16 v5, v19

    move-wide/from16 v22, v14

    move-object v14, v6

    .end local v14    # "time":J
    .local v22, "time":J
    move-object/from16 v6, v16

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v15

    .line 916
    .local v15, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_4

    .line 917
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v8, v14, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 918
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v8, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 920
    :cond_4
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v8, v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 922
    const-wide/16 v0, 0x0

    cmp-long v0, v20, v0

    if-lez v0, :cond_5

    .line 923
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v14, 0x0

    move-object/from16 v0, p0

    move-object v1, v15

    move-wide v2, v12

    move/from16 v6, p4

    move-object/from16 v7, p3

    move-object/from16 v18, v8

    .end local v8    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "cv":Landroid/content/ContentValues;
    move-object v8, v14

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_0

    .line 926
    .end local v18    # "cv":Landroid/content/ContentValues;
    .restart local v8    # "cv":Landroid/content/ContentValues;
    :cond_5
    move-object/from16 v18, v8

    .end local v8    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "cv":Landroid/content/ContentValues;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 928
    :goto_0
    return-void
.end method

.method private onCrossObjectSearchSmsAvailableUsingResUrl(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)V
    .locals 26
    .param p1, "smsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p3, "line"    # Ljava/lang/String;
    .param p4, "mIsGoforwardSync"    # Z

    .line 843
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjBufferDbSmsAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    nop

    .line 845
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 844
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 846
    .local v12, "bufferDbid":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v14, v0

    .line 847
    .local v14, "_id":J
    nop

    .line 848
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 847
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v16

    .line 849
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 850
    const-string/jumbo v8, "syncdirection"

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 849
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 851
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v1, "date"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 852
    .local v6, "time":J
    const-string v1, "body"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 853
    .local v5, "body":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyChangedObj find bufferDB: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 856
    const-string v3, "_bufferdbid=?"

    .line 857
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const/16 v18, 0x0

    aput-object v4, v2, v18

    move-object v4, v2

    .line 858
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 859
    .local v2, "cv":Landroid/content/ContentValues;
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    move-object/from16 v19, v3

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .local v19, "selectUpdate":Ljava/lang/String;
    const-string v3, "lastmodseq"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 860
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlagList:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v3

    .line 861
    .local v3, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 862
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v18, v3

    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v18, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const-string/jumbo v3, "read"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 861
    .end local v18    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_0
    move-object/from16 v18, v3

    .line 864
    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v18    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_0
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    move-object v10, v2

    .end local v2    # "cv":Landroid/content/ContentValues;
    .local v10, "cv":Landroid/content/ContentValues;
    move v2, v3

    move-object/from16 v11, v19

    move-wide/from16 v24, v14

    move-object v14, v4

    move-object/from16 v15, v18

    move-wide/from16 v18, v24

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v19    # "selectUpdate":Ljava/lang/String;
    .local v11, "selectUpdate":Ljava/lang/String;
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    .local v15, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v18, "_id":J
    move-wide v3, v12

    move-object/from16 v20, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v20, "body":Ljava/lang/String;
    move-object/from16 v5, v17

    move-wide/from16 v21, v6

    .end local v6    # "time":J
    .local v21, "time":J
    move-object/from16 v6, v16

    move-object v7, v15

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v7

    .line 866
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_1

    .line 867
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 868
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 870
    :cond_1
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v10, v11, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 872
    const-wide/16 v0, 0x0

    cmp-long v0, v18, v0

    if-lez v0, :cond_2

    .line 873
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move-wide v2, v12

    move/from16 v6, p4

    move-object/from16 v23, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v23, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v7, p3

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 876
    .end local v23    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_2
    move-object/from16 v23, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v23    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 878
    :goto_1
    return-void
.end method

.method private onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 4
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 1014
    nop

    .line 1015
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1014
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1016
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1017
    iget-object v1, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1018
    .local v1, "smsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1019
    const/4 v2, 0x0

    invoke-virtual {p0, v1, p2, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V

    goto :goto_0

    .line 1021
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "inconsistency between buffer or duplicated nms event"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1023
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1024
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_1
    return-void

    .line 1017
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "smsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1023
    .restart local v0    # "type":I
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_1
    move-exception v3

    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v3
.end method

.method private onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 4
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 1000
    nop

    .line 1001
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1000
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 1002
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventDeletedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1003
    iget-object v1, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1004
    .local v1, "smsCs":Landroid/database/Cursor;
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1005
    const/4 v2, 0x0

    invoke-virtual {p0, v1, p2, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    goto :goto_0

    .line 1007
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "inconsistency between buffer or duplicated nms event"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1009
    :goto_0
    if-eqz v1, :cond_1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1010
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_1
    return-void

    .line 1003
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "type":I
    .end local v1    # "smsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1009
    .restart local v0    # "type":I
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v3

    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v3
.end method

.method private updateCorrelationTagExtendedChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 5
    .param p1, "objtChange"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 1027
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateCorrelationTagExtendedChangedObj: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1029
    :try_start_0
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->content:[Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/RcsContent;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/RcsContent;->content:Ljava/lang/String;

    .line 1031
    .local v0, "body":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1032
    .local v2, "address":Ljava/lang/String;
    const-string v3, "IN"

    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->direction:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1033
    const/4 v1, 0x1

    .line 1034
    .local v1, "type":I
    iget-object v3, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v3, v3, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->sender:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    goto :goto_0

    .line 1036
    .end local v1    # "type":I
    :cond_0
    const/4 v3, 0x2

    .line 1037
    .local v3, "type":I
    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v4, v4, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->recipients:[Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoPushNotificationRecipients;

    aget-object v1, v4, v1

    iget-object v1, v1, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoPushNotificationRecipients;->uri:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    move v1, v3

    .line 1039
    .end local v3    # "type":I
    .restart local v1    # "type":I
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    .line 1040
    invoke-interface {v3, v2, v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getSmsHashTagOrCorrelationTag(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1041
    .local v3, "hash":Ljava/lang/String;
    iput-object v3, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1044
    .end local v0    # "body":Ljava/lang/String;
    .end local v1    # "type":I
    .end local v2    # "address":Ljava/lang/String;
    .end local v3    # "hash":Ljava/lang/String;
    goto :goto_1

    .line 1042
    :catch_0
    move-exception v0

    .line 1043
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateCorrelationTag: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1045
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method


# virtual methods
.method public cleanAllBufferDB()V
    .locals 1

    .line 717
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->cleanAllBufferDB()V

    .line 718
    return-void
.end method

.method public deleteSMSBufferDBwithResUrl(Ljava/lang/String;)I
    .locals 1
    .param p1, "resurl"    # Ljava/lang/String;

    .line 482
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->deleteSMSBufferDBwithResUrl(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public handleCrossSearchChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)Z
    .locals 4
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "mIsGoforwardSync"    # Z

    .line 806
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCrossSearchChangedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->updateCorrelationTagExtendedChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 808
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 809
    .local v0, "cs":Landroid/database/Cursor;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 810
    invoke-virtual {p0, v0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 811
    nop

    .line 813
    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 811
    return v1

    .line 808
    :catchall_0
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 813
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 814
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 815
    .restart local v0    # "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_2

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 816
    invoke-virtual {p0, v0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 817
    nop

    .line 819
    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 817
    return v1

    .line 814
    :catchall_2
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 819
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_3
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_2
    if-eqz v0, :cond_3

    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 820
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public handleCrossSearchObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Z
    .locals 4
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "line"    # Ljava/lang/String;
    .param p3, "mIsGoforwardSync"    # Z

    .line 825
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleCrossSearchObj():  line: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " objt: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 827
    .local v0, "cs":Landroid/database/Cursor;
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 828
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onCrossObjectSearchSmsAvailableUsingResUrl(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 829
    nop

    .line 831
    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 829
    return v1

    .line 826
    :catchall_0
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "line":Ljava/lang/String;
    .end local p3    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 831
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "line":Ljava/lang/String;
    .restart local p3    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 832
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 833
    .restart local v0    # "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_2

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 834
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onCrossObjectSearchSmsAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 835
    nop

    .line 837
    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 835
    return v1

    .line 832
    :catchall_2
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "line":Ljava/lang/String;
    .end local p3    # "mIsGoforwardSync":Z
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 837
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "line":Ljava/lang/String;
    .restart local p3    # "mIsGoforwardSync":Z
    :catchall_3
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_2
    if-eqz v0, :cond_3

    invoke-static {v2, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 838
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method public handleExistingBufferForDeviceLegacyUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 19
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;
    .param p3, "mIsGoforwardSync"    # Z
    .param p4, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 387
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleExistingBufferForDeviceLegacyUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 388
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v12, v0

    .line 389
    .local v12, "cv":Landroid/content/ContentValues;
    nop

    .line 390
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 389
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v13

    .line 391
    .local v13, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 392
    const-string/jumbo v1, "syncdirection"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 391
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v14

    .line 393
    .local v14, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "_bufferdbid"

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15

    .line 394
    .local v15, "bufferDbId":J
    const-string v2, "linenum"

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 395
    .local v17, "line":Ljava/lang/String;
    iget-object v2, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    iget-object v8, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    move-wide v4, v15

    move-object v6, v14

    move-object v7, v13

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v8

    .line 397
    .local v8, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v2, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_0

    .line 398
    iget-object v2, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v12, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 399
    iget-object v1, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v12, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 401
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 402
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v2, "read"

    invoke-virtual {v12, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 404
    :cond_1
    iget v0, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mTableindex:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_3

    .line 405
    const-string v0, "_bufferdbid=?"

    .line 406
    .local v0, "select":Ljava/lang/String;
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static/range {v15 .. v16}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 407
    .local v1, "selectionArgs":[Ljava/lang/String;
    const-string v2, "_id"

    invoke-interface {v10, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v10, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 408
    .local v3, "_id":I
    iget-wide v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    int-to-long v6, v3

    cmp-long v4, v4, v6

    if-eqz v4, :cond_2

    .line 409
    iget-wide v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v12, v2, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 411
    :cond_2
    iget-object v2, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mTableindex:I

    invoke-virtual {v2, v4, v12, v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 413
    .end local v0    # "select":Ljava/lang/String;
    .end local v1    # "selectionArgs":[Ljava/lang/String;
    .end local v3    # "_id":I
    :cond_3
    iget-boolean v0, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v0, :cond_4

    .line 414
    iget v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mTableindex:I

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object v1, v8

    move-wide v2, v15

    move/from16 v6, p3

    move-object/from16 v7, v17

    move-object/from16 v18, v8

    .end local v8    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v18, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v8, p4

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_0

    .line 413
    .end local v18    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v8    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_4
    move-object/from16 v18, v8

    .line 417
    .end local v8    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v18    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    return-void
.end method

.method public handleNonExistingBufferForDeviceLegacyUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;)V
    .locals 5
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;

    .line 420
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNonExistingBufferForDeviceLegacyUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 422
    .local v0, "cv":Landroid/content/ContentValues;
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncdirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 423
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncaction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 424
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mLine:Ljava/lang/String;

    const-string v2, "linenum"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mTableindex:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 426
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;->mRowId:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->querySMSUseRowId(J)Landroid/database/Cursor;

    move-result-object v1

    .local v1, "smsCs":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 427
    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 428
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v4, 0x0

    invoke-virtual {v3, v1, v0, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->insertToSMSBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 426
    :catchall_0
    move-exception v2

    .end local v0    # "cv":Landroid/content/ContentValues;
    .end local v1    # "smsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 430
    .restart local v0    # "cv":Landroid/content/ContentValues;
    .restart local v1    # "smsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 434
    .end local v1    # "smsCs":Landroid/database/Cursor;
    :cond_1
    return-void

    .line 432
    :cond_2
    return-void
.end method

.method public handleNormalSyncObjectSmsDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 30
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 154
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "read"

    const-string/jumbo v1, "syncdirection"

    const-string/jumbo v2, "syncaction"

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleNormalSyncObjectSmsDownload: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    const-wide/16 v12, -0x1

    .line 156
    .local v12, "rowId":J
    :try_start_0
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v14, v3

    .line 158
    .local v14, "cs":Landroid/database/Cursor;
    if-eqz v14, :cond_4

    :try_start_1
    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 159
    const-string v6, "_bufferdbid"

    .line 160
    invoke-interface {v14, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 159
    invoke-interface {v14, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    int-to-long v6, v6

    .line 161
    .local v6, "bufferDbid":J
    const-string v8, "date"

    invoke-interface {v14, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v14, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 162
    .local v8, "time":J
    const-string v15, "_id"

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    int-to-long v3, v15

    .line 163
    .local v3, "_id":J
    const-string v15, "linenum"

    .line 164
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    .line 163
    invoke-interface {v14, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    move-wide v9, v8

    .end local v8    # "time":J
    .local v9, "time":J
    move-object v8, v15

    .line 165
    .local v8, "line":Ljava/lang/String;
    nop

    .line 166
    :try_start_2
    invoke-interface {v14, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    invoke-interface {v14, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    .line 165
    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v15

    .line 167
    .local v15, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 168
    invoke-interface {v14, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 167
    invoke-static {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v5

    .line 169
    .local v5, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    move-object/from16 v17, v5

    .end local v5    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v5, "body"

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 170
    .local v5, "body":Ljava/lang/String;
    move-wide/from16 v23, v12

    .end local v12    # "rowId":J
    .local v23, "rowId":J
    :try_start_3
    sget-object v12, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v15

    .end local v15    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v18, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const-string v15, "handleObjectSMSCloudSearch find bufferDB: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, " id: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v15, " time: "

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v15, " body:"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    const-string v12, "_bufferdbid=?"

    .line 174
    .local v12, "selectUpdate":Ljava/lang/String;
    const/4 v13, 0x1

    new-array v15, v13, [Ljava/lang/String;

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v19

    const/16 v16, 0x0

    aput-object v19, v15, v16

    .line 175
    .local v15, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v16, Landroid/content/ContentValues;

    invoke-direct/range {v16 .. v16}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v25, v16

    .line 176
    .local v25, "cv":Landroid/content/ContentValues;
    const-string v13, "lastmodseq"

    move-object/from16 v26, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v26, "body":Ljava/lang/String;
    iget-object v5, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    move-wide/from16 v19, v9

    move-object/from16 v9, v25

    .end local v25    # "cv":Landroid/content/ContentValues;
    .local v9, "cv":Landroid/content/ContentValues;
    .local v19, "time":J
    invoke-virtual {v9, v13, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 177
    const-string/jumbo v5, "res_url"

    iget-object v10, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 178
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 177
    invoke-virtual {v9, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string/jumbo v5, "parentfolder"

    iget-object v10, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 180
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 179
    invoke-virtual {v9, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    const-string/jumbo v5, "path"

    iget-object v10, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v14, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const/4 v10, 0x1

    if-ne v5, v10, :cond_0

    .line 184
    :try_start_4
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 185
    .end local v18    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v5, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v13, v10

    move-object v10, v5

    .end local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v10, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    goto :goto_0

    .line 156
    .end local v3    # "_id":J
    .end local v5    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v6    # "bufferDbid":J
    .end local v8    # "line":Ljava/lang/String;
    .end local v9    # "cv":Landroid/content/ContentValues;
    .end local v10    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v12    # "selectUpdate":Ljava/lang/String;
    .end local v15    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v19    # "time":J
    .end local v26    # "body":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v1, v14

    move-wide/from16 v12, v23

    move-object/from16 v14, p0

    goto/16 :goto_6

    .line 182
    .restart local v3    # "_id":J
    .restart local v6    # "bufferDbid":J
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v9    # "cv":Landroid/content/ContentValues;
    .restart local v12    # "selectUpdate":Ljava/lang/String;
    .restart local v15    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .restart local v18    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v19    # "time":J
    .restart local v26    # "body":Ljava/lang/String;
    :cond_0
    move-object/from16 v13, v17

    move-object/from16 v10, v18

    .line 187
    .end local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v18    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v10, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v13, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :goto_0
    :try_start_5
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object/from16 v25, v14

    .end local v14    # "cs":Landroid/database/Cursor;
    .local v25, "cs":Landroid/database/Cursor;
    :try_start_6
    iget-object v14, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v5, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 188
    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 190
    :cond_1
    move-object/from16 v14, p0

    move-wide/from16 v27, v19

    .end local v19    # "time":J
    .local v27, "time":J
    :try_start_7
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v5, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    move-object/from16 v29, v8

    .end local v8    # "line":Ljava/lang/String;
    .local v29, "line":Ljava/lang/String;
    iget-object v8, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v16, v0

    move/from16 v17, v5

    move-wide/from16 v18, v6

    move-object/from16 v20, v13

    move-object/from16 v21, v10

    move-object/from16 v22, v8

    invoke-virtual/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v0

    .line 192
    .local v0, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v5, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v5, :cond_2

    .line 193
    iget-object v5, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v9, v1, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 194
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 196
    :cond_2
    iget-object v1, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v9, v12, v15}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 198
    const-wide/16 v1, 0x0

    cmp-long v1, v3, v1

    if-lez v1, :cond_3

    .line 199
    const/4 v5, 0x3

    const/4 v8, 0x0

    iget-boolean v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move/from16 v17, v2

    move-object v2, v0

    move-wide/from16 v18, v3

    .end local v3    # "_id":J
    .local v18, "_id":J
    move-wide v3, v6

    move-object/from16 v20, v26

    .end local v26    # "body":Ljava/lang/String;
    .local v20, "body":Ljava/lang/String;
    move-wide/from16 v21, v6

    .end local v6    # "bufferDbid":J
    .local v21, "bufferDbid":J
    move v6, v8

    move/from16 v7, v17

    move-object/from16 v17, v9

    .end local v9    # "cv":Landroid/content/ContentValues;
    .local v17, "cv":Landroid/content/ContentValues;
    move-object/from16 v9, v16

    move-object/from16 v8, v29

    .end local v29    # "line":Ljava/lang/String;
    .restart local v8    # "line":Ljava/lang/String;
    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 203
    .end local v8    # "line":Ljava/lang/String;
    .end local v17    # "cv":Landroid/content/ContentValues;
    .end local v18    # "_id":J
    .end local v20    # "body":Ljava/lang/String;
    .end local v21    # "bufferDbid":J
    .restart local v3    # "_id":J
    .restart local v6    # "bufferDbid":J
    .restart local v9    # "cv":Landroid/content/ContentValues;
    .restart local v26    # "body":Ljava/lang/String;
    .restart local v29    # "line":Ljava/lang/String;
    :cond_3
    move-wide/from16 v18, v3

    move-wide/from16 v21, v6

    move-object/from16 v17, v9

    move-object/from16 v20, v26

    move-object/from16 v8, v29

    .end local v3    # "_id":J
    .end local v6    # "bufferDbid":J
    .end local v9    # "cv":Landroid/content/ContentValues;
    .end local v26    # "body":Ljava/lang/String;
    .end local v29    # "line":Ljava/lang/String;
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v17    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "_id":J
    .restart local v20    # "body":Ljava/lang/String;
    .restart local v21    # "bufferDbid":J
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "Message app does not have such record yet"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 205
    .end local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v8    # "line":Ljava/lang/String;
    .end local v10    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v12    # "selectUpdate":Ljava/lang/String;
    .end local v13    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v15    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v17    # "cv":Landroid/content/ContentValues;
    .end local v18    # "_id":J
    .end local v20    # "body":Ljava/lang/String;
    .end local v21    # "bufferDbid":J
    .end local v27    # "time":J
    :goto_1
    move-wide/from16 v12, v23

    goto/16 :goto_4

    .line 156
    :catchall_1
    move-exception v0

    move-object v2, v0

    move-wide/from16 v12, v23

    move-object/from16 v1, v25

    goto/16 :goto_6

    :catchall_2
    move-exception v0

    move-object/from16 v14, p0

    move-object v2, v0

    move-wide/from16 v12, v23

    move-object/from16 v1, v25

    goto/16 :goto_6

    .end local v25    # "cs":Landroid/database/Cursor;
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_3
    move-exception v0

    move-object/from16 v25, v14

    move-object/from16 v14, p0

    move-object v2, v0

    move-wide/from16 v12, v23

    move-object/from16 v1, v25

    .end local v14    # "cs":Landroid/database/Cursor;
    .restart local v25    # "cs":Landroid/database/Cursor;
    goto/16 :goto_6

    .end local v23    # "rowId":J
    .end local v25    # "cs":Landroid/database/Cursor;
    .local v12, "rowId":J
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_4
    move-exception v0

    move-wide/from16 v23, v12

    move-object/from16 v25, v14

    move-object/from16 v14, p0

    goto :goto_2

    :catchall_5
    move-exception v0

    move-wide/from16 v23, v12

    move-object/from16 v25, v14

    move-object v14, v10

    :goto_2
    move-object v2, v0

    move-object/from16 v1, v25

    .end local v12    # "rowId":J
    .end local v14    # "cs":Landroid/database/Cursor;
    .restart local v23    # "rowId":J
    .restart local v25    # "cs":Landroid/database/Cursor;
    goto/16 :goto_6

    .line 158
    .end local v23    # "rowId":J
    .end local v25    # "cs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local v14    # "cs":Landroid/database/Cursor;
    :cond_4
    move-wide/from16 v23, v12

    move-object/from16 v25, v14

    move-object v14, v10

    .line 206
    .end local v12    # "rowId":J
    .end local v14    # "cs":Landroid/database/Cursor;
    .restart local v23    # "rowId":J
    .restart local v25    # "cs":Landroid/database/Cursor;
    :try_start_8
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "SMS not found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v11, v3, v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->insertSMSUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;ZJ)J

    move-result-wide v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 208
    .end local v23    # "rowId":J
    .local v3, "rowId":J
    :try_start_9
    const-string v0, "OUT"

    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    if-nez v0, :cond_5

    :try_start_a
    const-string v0, "IN"

    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 210
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    .line 211
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->isOver72Hours(Ljava/lang/String;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-eqz v0, :cond_6

    goto :goto_3

    .line 156
    :catchall_6
    move-exception v0

    move-object v2, v0

    move-wide v12, v3

    move-object/from16 v1, v25

    goto :goto_6

    .line 211
    :cond_5
    :goto_3
    :try_start_b
    iget-boolean v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    if-nez v0, :cond_6

    .line 213
    :try_start_c
    iget-object v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 214
    .restart local v8    # "line":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    iget-boolean v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z

    const/4 v9, 0x0

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 220
    .end local v8    # "line":Ljava/lang/String;
    :cond_6
    move-wide v12, v3

    .end local v3    # "rowId":J
    .restart local v12    # "rowId":J
    :goto_4
    if-eqz v25, :cond_7

    move-object/from16 v1, v25

    const/4 v0, 0x0

    .end local v25    # "cs":Landroid/database/Cursor;
    .local v1, "cs":Landroid/database/Cursor;
    :try_start_d
    invoke-static {v0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_d
    .catch Ljava/lang/NullPointerException; {:try_start_d .. :try_end_d} :catch_0

    goto :goto_5

    .end local v1    # "cs":Landroid/database/Cursor;
    .restart local v25    # "cs":Landroid/database/Cursor;
    :cond_7
    move-object/from16 v1, v25

    .line 222
    .end local v25    # "cs":Landroid/database/Cursor;
    :goto_5
    goto :goto_8

    .line 156
    .end local v12    # "rowId":J
    .restart local v3    # "rowId":J
    .restart local v25    # "cs":Landroid/database/Cursor;
    :catchall_7
    move-exception v0

    move-object/from16 v1, v25

    move-object v2, v0

    move-wide v12, v3

    .end local v25    # "cs":Landroid/database/Cursor;
    .restart local v1    # "cs":Landroid/database/Cursor;
    goto :goto_6

    .end local v1    # "cs":Landroid/database/Cursor;
    .end local v3    # "rowId":J
    .restart local v23    # "rowId":J
    .restart local v25    # "cs":Landroid/database/Cursor;
    :catchall_8
    move-exception v0

    move-object/from16 v1, v25

    move-object v2, v0

    move-wide/from16 v12, v23

    .end local v23    # "rowId":J
    .end local v25    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :goto_6
    :try_start_e
    throw v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    .line 220
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_9
    move-exception v0

    move-object v3, v0

    if-eqz v1, :cond_8

    :try_start_f
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v12    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :cond_8
    throw v3
    :try_end_f
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_f} :catch_0

    .end local v1    # "cs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catch_0
    move-exception v0

    goto :goto_7

    :catch_1
    move-exception v0

    move-object v14, v10

    move-wide/from16 v23, v12

    .line 221
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_7
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "null pointer exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_8
    return-wide v12
.end method

.method public handleObjectSMSCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 36
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 64
    move-object/from16 v14, p0

    move-object/from16 v15, p1

    const-string/jumbo v0, "read"

    const-string/jumbo v1, "syncdirection"

    const-string/jumbo v2, "syncaction"

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleObjectSMSCloudSearch: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    const/4 v3, 0x0

    .line 66
    .local v3, "cs":Landroid/database/Cursor;
    const-wide/16 v10, -0x1

    .line 68
    .local v10, "rowId":J
    :try_start_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSmsInitialSearchUsingResUrl()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-eqz v4, :cond_0

    .line 69
    :try_start_1
    iget-object v4, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    move-object v3, v4

    move-object v13, v3

    goto :goto_0

    .line 143
    :catch_0
    move-exception v0

    goto/16 :goto_5

    .line 71
    :cond_0
    :try_start_2
    iget-object v4, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    move-object v3, v4

    move-object v13, v3

    .line 74
    .end local v3    # "cs":Landroid/database/Cursor;
    .local v13, "cs":Landroid/database/Cursor;
    :goto_0
    if-eqz v13, :cond_5

    :try_start_3
    invoke-interface {v13}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 75
    const-string v4, "_bufferdbid"

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v8, v4

    .line 76
    .local v8, "id":J
    const-string v4, "date"

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 77
    .local v6, "time":J
    nop

    .line 78
    invoke-interface {v13, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 77
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v21

    .line 79
    .local v21, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 80
    invoke-interface {v13, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 79
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v20

    .line 81
    .local v20, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v4, "body"

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v13, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .line 82
    .local v12, "body":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleObjectSMSCloudSearch find bufferDB: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    const-string v3, "_bufferdbid=?"

    move-object v5, v3

    .line 86
    .local v5, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v17

    const/16 v16, 0x0

    aput-object v17, v4, v16

    .line 87
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v17, Landroid/content/ContentValues;

    invoke-direct/range {v17 .. v17}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v29, v17

    .line 88
    .local v29, "cv":Landroid/content/ContentValues;
    const-string v3, "lastmodseq"

    move-wide/from16 v30, v6

    .end local v6    # "time":J
    .local v30, "time":J
    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    move-object/from16 v7, v29

    .end local v29    # "cv":Landroid/content/ContentValues;
    .local v7, "cv":Landroid/content/ContentValues;
    invoke-virtual {v7, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 89
    const-string/jumbo v3, "res_url"

    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 90
    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 89
    invoke-virtual {v7, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    const-string/jumbo v3, "parentfolder"

    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 92
    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 91
    invoke-virtual {v7, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string/jumbo v3, "path"

    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance v3, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-wide/from16 v32, v10

    .end local v10    # "rowId":J
    .local v32, "rowId":J
    :try_start_4
    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v3, v6, v10}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 96
    .local v3, "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const/4 v6, 0x0

    iput-boolean v6, v3, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    .line 97
    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 98
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    const/4 v10, 0x1

    invoke-virtual {v3, v10, v0, v6}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->setIsChangedActionAndDirection(ZLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;)V

    move-object v0, v3

    goto :goto_1

    .line 100
    :cond_1
    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6, v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 101
    invoke-interface {v13, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v13, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-nez v6, :cond_2

    .line 103
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 105
    :cond_2
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v6, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    sget-object v22, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v16, v0

    move/from16 v17, v6

    move-wide/from16 v18, v8

    invoke-virtual/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v0

    .end local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v0, "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_1

    .line 108
    .end local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_3
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v6, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    sget-object v28, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v22, v0

    move/from16 v23, v6

    move-wide/from16 v24, v8

    move-object/from16 v26, v20

    move-object/from16 v27, v21

    invoke-virtual/range {v22 .. v28}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v0

    .line 111
    .end local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_1
    iget-object v3, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v6, 0x3

    invoke-virtual {v3, v15, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 113
    iget-boolean v3, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v3, :cond_4

    .line 114
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v7, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 115
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v7, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 116
    iget-object v1, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v2, 0x3

    invoke-virtual {v1, v2, v7, v5, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 118
    const/4 v6, 0x3

    const/4 v10, 0x0

    iget-boolean v11, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z

    iget-object v3, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object v2, v0

    move-object/from16 v17, v3

    move-object/from16 v34, v4

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v34, "selectionArgsUpdate":[Ljava/lang/String;
    move-wide v3, v8

    move-object/from16 v35, v5

    .end local v5    # "selectUpdate":Ljava/lang/String;
    .local v35, "selectUpdate":Ljava/lang/String;
    move v5, v6

    move-wide/from16 v18, v30

    .end local v30    # "time":J
    .local v18, "time":J
    move v6, v10

    move-object v10, v7

    .end local v7    # "cv":Landroid/content/ContentValues;
    .local v10, "cv":Landroid/content/ContentValues;
    move v7, v11

    move-wide/from16 v22, v8

    .end local v8    # "id":J
    .local v22, "id":J
    move-object/from16 v8, v17

    move-object/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_2

    .line 122
    .end local v10    # "cv":Landroid/content/ContentValues;
    .end local v18    # "time":J
    .end local v22    # "id":J
    .end local v34    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v35    # "selectUpdate":Ljava/lang/String;
    .restart local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v5    # "selectUpdate":Ljava/lang/String;
    .restart local v7    # "cv":Landroid/content/ContentValues;
    .restart local v8    # "id":J
    .restart local v30    # "time":J
    :cond_4
    move-object/from16 v34, v4

    move-object/from16 v35, v5

    move-object v10, v7

    move-wide/from16 v22, v8

    move-wide/from16 v18, v30

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v5    # "selectUpdate":Ljava/lang/String;
    .end local v7    # "cv":Landroid/content/ContentValues;
    .end local v8    # "id":J
    .end local v30    # "time":J
    .restart local v10    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "time":J
    .restart local v22    # "id":J
    .restart local v34    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v35    # "selectUpdate":Ljava/lang/String;
    iget-object v1, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    move-object/from16 v3, v34

    move-object/from16 v2, v35

    const/4 v4, 0x3

    .end local v34    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v35    # "selectUpdate":Ljava/lang/String;
    .local v2, "selectUpdate":Ljava/lang/String;
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    invoke-virtual {v1, v4, v10, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 125
    .end local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v10    # "cv":Landroid/content/ContentValues;
    .end local v12    # "body":Ljava/lang/String;
    .end local v18    # "time":J
    .end local v20    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v21    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v22    # "id":J
    :goto_2
    move-object v1, v13

    goto/16 :goto_4

    .line 146
    :catchall_0
    move-exception v0

    goto/16 :goto_7

    .line 143
    :catch_1
    move-exception v0

    move-object v3, v13

    move-wide/from16 v10, v32

    goto/16 :goto_5

    .line 146
    .end local v32    # "rowId":J
    .local v10, "rowId":J
    :catchall_1
    move-exception v0

    move-wide/from16 v32, v10

    .end local v10    # "rowId":J
    .restart local v32    # "rowId":J
    goto/16 :goto_7

    .line 143
    .end local v32    # "rowId":J
    .restart local v10    # "rowId":J
    :catch_2
    move-exception v0

    move-wide/from16 v32, v10

    move-object v3, v13

    .end local v10    # "rowId":J
    .restart local v32    # "rowId":J
    goto/16 :goto_5

    .line 74
    .end local v32    # "rowId":J
    .restart local v10    # "rowId":J
    :cond_5
    move-wide/from16 v32, v10

    .line 126
    .end local v10    # "rowId":J
    .restart local v32    # "rowId":J
    :try_start_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "SMS not found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v15, v3, v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->insertSMSUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;ZJ)J

    move-result-wide v3
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 128
    .end local v32    # "rowId":J
    .local v3, "rowId":J
    :try_start_6
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v15, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 130
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0, v15}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->shouldSkipMessage(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_5
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v0, :cond_6

    .line 131
    :try_start_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Deleting Zcode message from Cloud"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    const/4 v2, 0x3

    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    iget-object v6, v14, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->deleteMessageFromCloud(IJLjava/lang/String;Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;)V
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object v1, v13

    goto :goto_3

    .line 146
    :catchall_2
    move-exception v0

    move-wide/from16 v32, v3

    goto/16 :goto_7

    .line 143
    :catch_3
    move-exception v0

    move-wide v10, v3

    move-object v3, v13

    goto/16 :goto_5

    .line 136
    :cond_6
    :try_start_8
    iget-object v0, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 137
    .local v12, "line":Ljava/lang/String;
    new-instance v6, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v6, v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    iget-boolean v11, v15, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    const/4 v0, 0x0

    move-object/from16 v5, p0

    move-wide v7, v3

    move-object v1, v13

    .end local v13    # "cs":Landroid/database/Cursor;
    .local v1, "cs":Landroid/database/Cursor;
    move-object v13, v0

    :try_start_9
    invoke-virtual/range {v5 .. v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_4
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 146
    .end local v12    # "line":Ljava/lang/String;
    :goto_3
    move-wide/from16 v32, v3

    .end local v3    # "rowId":J
    .restart local v32    # "rowId":J
    :goto_4
    if-eqz v1, :cond_8

    .line 147
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_6

    .line 146
    .end local v32    # "rowId":J
    .restart local v3    # "rowId":J
    :catchall_3
    move-exception v0

    move-object v13, v1

    move-wide/from16 v32, v3

    goto :goto_7

    .line 143
    :catch_4
    move-exception v0

    move-wide v10, v3

    move-object v3, v1

    goto :goto_5

    .line 146
    .end local v1    # "cs":Landroid/database/Cursor;
    .restart local v13    # "cs":Landroid/database/Cursor;
    :catchall_4
    move-exception v0

    move-object v1, v13

    move-wide/from16 v32, v3

    .end local v13    # "cs":Landroid/database/Cursor;
    .restart local v1    # "cs":Landroid/database/Cursor;
    goto :goto_7

    .line 143
    .end local v1    # "cs":Landroid/database/Cursor;
    .restart local v13    # "cs":Landroid/database/Cursor;
    :catch_5
    move-exception v0

    move-object v1, v13

    move-wide v10, v3

    move-object v3, v1

    .end local v13    # "cs":Landroid/database/Cursor;
    .restart local v1    # "cs":Landroid/database/Cursor;
    goto :goto_5

    .line 146
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local v3    # "rowId":J
    .restart local v13    # "cs":Landroid/database/Cursor;
    .restart local v32    # "rowId":J
    :catchall_5
    move-exception v0

    move-object v1, v13

    .end local v13    # "cs":Landroid/database/Cursor;
    .restart local v1    # "cs":Landroid/database/Cursor;
    goto :goto_7

    .line 143
    .end local v1    # "cs":Landroid/database/Cursor;
    .restart local v13    # "cs":Landroid/database/Cursor;
    :catch_6
    move-exception v0

    move-object v1, v13

    move-object v3, v1

    move-wide/from16 v10, v32

    .end local v13    # "cs":Landroid/database/Cursor;
    .restart local v1    # "cs":Landroid/database/Cursor;
    goto :goto_5

    .line 146
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local v32    # "rowId":J
    .local v3, "cs":Landroid/database/Cursor;
    .restart local v10    # "rowId":J
    :catchall_6
    move-exception v0

    move-wide/from16 v32, v10

    move-object v13, v3

    .end local v10    # "rowId":J
    .restart local v32    # "rowId":J
    goto :goto_7

    .line 143
    .end local v32    # "rowId":J
    .restart local v10    # "rowId":J
    :catch_7
    move-exception v0

    move-wide/from16 v32, v10

    .line 144
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_5
    :try_start_a
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nullpointer exception: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 146
    nop

    .end local v0    # "e":Ljava/lang/NullPointerException;
    if-eqz v3, :cond_7

    .line 147
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 150
    :cond_7
    move-object v1, v3

    move-wide/from16 v32, v10

    .end local v3    # "cs":Landroid/database/Cursor;
    .end local v10    # "rowId":J
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local v32    # "rowId":J
    :cond_8
    :goto_6
    return-wide v32

    .line 146
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local v32    # "rowId":J
    .restart local v3    # "cs":Landroid/database/Cursor;
    .restart local v10    # "rowId":J
    :catchall_7
    move-exception v0

    move-object v13, v3

    move-wide/from16 v32, v10

    .end local v3    # "cs":Landroid/database/Cursor;
    .end local v10    # "rowId":J
    .restart local v13    # "cs":Landroid/database/Cursor;
    .restart local v32    # "rowId":J
    :goto_7
    if-eqz v13, :cond_9

    .line 147
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    :cond_9
    throw v0
.end method

.method public insertToSMSBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "cvFlags"    # Landroid/content/ContentValues;
    .param p3, "isGoForwardSync"    # Z

    .line 528
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->insertToSMSBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;Z)J

    .line 529
    return-void
.end method

.method public notifyMsgAppDeleteFail(IJLjava/lang/String;)V
    .locals 6
    .param p1, "dbIndex"    # I
    .param p2, "bufferDbId"    # J
    .param p4, "line"    # Ljava/lang/String;

    .line 1091
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyMsgAppDeleteFail, dbIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bufferDbId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " line: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    invoke-static {p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1091
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1093
    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 1094
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 1095
    .local v0, "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    .line 1096
    .local v1, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v3, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1097
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 1098
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1100
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1098
    const-string v4, "MessageApp"

    const-string v5, "SMS"

    invoke-interface {v2, v4, v5, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyAppCloudDeleteFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1102
    .end local v0    # "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    .end local v1    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_0
    return-void
.end method

.method public notifyMsgAppFetchBuffer(Landroid/database/Cursor;I)V
    .locals 9
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "type"    # I

    .line 437
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyMsgAppFetchBuffer: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    const/4 v0, 0x3

    if-ne p2, v0, :cond_2

    .line 439
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "notifying message app to fetch SMS"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 442
    .local v0, "jsonArrayRowIdsSMS":Lcom/google/gson/JsonArray;
    :cond_0
    nop

    .line 443
    const-string v1, "_bufferdbid"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 442
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 444
    .local v1, "bufferDBid":I
    new-instance v2, Lcom/google/gson/JsonObject;

    invoke-direct {v2}, Lcom/google/gson/JsonObject;-><init>()V

    .line 445
    .local v2, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v2, v4, v3}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    invoke-virtual {v0, v2}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 447
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    iget v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mMaxNumMsgsNotifyAppInIntent:I

    const-string v5, "SMS"

    const-string v6, "MessageApp"

    const-string v7, "notify message app: SMS: "

    if-ne v3, v4, :cond_1

    .line 448
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 452
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v4

    .line 449
    invoke-interface {v3, v6, v5, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    new-instance v3, Lcom/google/gson/JsonArray;

    invoke-direct {v3}, Lcom/google/gson/JsonArray;-><init>()V

    move-object v0, v3

    .line 455
    .end local v1    # "bufferDBid":I
    .end local v2    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 456
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 457
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 460
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v2

    .line 458
    invoke-interface {v1, v6, v5, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    .end local v0    # "jsonArrayRowIdsSMS":Lcom/google/gson/JsonArray;
    :cond_2
    return-void
.end method

.method public onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 10
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .param p2, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 722
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAppOperationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 723
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;

    iget v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    iget v5, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mRowId:I

    iget-object v6, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mCorrelationTag:Ljava/lang/String;

    iget-object v7, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mCorrelationId:Ljava/lang/String;

    iget-object v8, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mCorrelationId:Ljava/lang/String;

    iget-object v9, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mLine:Ljava/lang/String;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    .local v0, "devicelegacy":Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleDeviceLegacyUpdateParam(Lcom/sec/internal/ims/cmstore/params/DeviceLegacyUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 728
    return-void
.end method

.method public onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 25
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 626
    move-object/from16 v10, p0

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCloudUpdateFlagSuccess: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    .line 628
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 627
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .line 629
    .local v12, "cs":Landroid/database/Cursor;
    if-eqz v12, :cond_4

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 630
    nop

    .line 631
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 630
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v2

    move-object v9, v2

    .line 632
    .local v9, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 633
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 632
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 634
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "linenum"

    .line 635
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 634
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 637
    .local v8, "line":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 638
    iget-object v13, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    .line 639
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v19, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 638
    move-wide v15, v2

    move-object/from16 v18, v9

    invoke-virtual/range {v13 .. v19}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v13, v2

    .local v2, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_0

    .line 641
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 642
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    .line 643
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v24, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 642
    move-object/from16 v18, v2

    move/from16 v19, v3

    move-wide/from16 v20, v4

    move-object/from16 v22, v17

    move-object/from16 v23, v9

    invoke-virtual/range {v18 .. v24}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v13, v2

    .restart local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_0

    .line 646
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_1
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 647
    .restart local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudUpdateFlagSuccess: something wrong not processed cloud callback"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v13, v2

    .line 651
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v13, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    iget-boolean v2, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_2

    .line 652
    const-string v2, "_bufferdbid=?"

    .line 653
    .local v2, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 654
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v5

    iget-wide v5, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 653
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 655
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 656
    .local v4, "cv":Landroid/content/ContentValues;
    iget-object v5, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 657
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 658
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 661
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v4    # "cv":Landroid/content/ContentValues;
    :cond_2
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 662
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-wide v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 663
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 662
    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v7, p2

    move-object v14, v9

    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v14, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move-object v9, v0

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 661
    .end local v14    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_3
    move-object v14, v9

    .line 666
    .end local v8    # "line":Ljava/lang/String;
    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v13    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :goto_1
    goto :goto_2

    .line 667
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCloudUpdateFlagSuccess: something wrong db not foundable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 669
    :goto_2
    if-eqz v12, :cond_5

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 670
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_5
    return-void

    .line 627
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 669
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_6

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v2
.end method

.method public onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 21
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 673
    move-object/from16 v10, p0

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCloudUploadSuccess: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v2

    if-nez v2, :cond_0

    .line 675
    return-void

    .line 677
    :cond_0
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    .line 678
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 677
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .local v12, "cs":Landroid/database/Cursor;
    const/4 v13, 0x0

    .line 679
    if-eqz v12, :cond_3

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 680
    nop

    .line 681
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 680
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 682
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 683
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 682
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v18

    .line 684
    .local v18, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    iget-object v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    .line 685
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v20, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->Inserted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 684
    move-wide/from16 v16, v2

    invoke-virtual/range {v14 .. v20}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v14, v2

    .line 687
    .local v14, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const-string v2, "linenum"

    .line 688
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 687
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 689
    .local v8, "line":Ljava/lang/String;
    iget-boolean v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_1

    .line 690
    const-string v2, "_bufferdbid=?"

    .line 691
    .local v2, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 692
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v5

    iget-wide v5, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 691
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 693
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 694
    .local v4, "cv":Landroid/content/ContentValues;
    iget-object v5, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 695
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 696
    const-string/jumbo v0, "res_url"

    .line 697
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 696
    invoke-virtual {v4, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    const-string/jumbo v0, "path"

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->path:Ljava/lang/String;

    invoke-virtual {v4, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 699
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 701
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 702
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    .line 701
    invoke-virtual {v0, v1, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertResUrlinSummaryIfNonExist(Ljava/lang/String;I)J

    .line 705
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v4    # "cv":Landroid/content/ContentValues;
    :cond_1
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 706
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-wide v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 707
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v6, 0x0

    const/4 v9, 0x0

    .line 706
    move-object/from16 v1, p0

    move-object v2, v14

    move/from16 v7, p2

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 710
    .end local v8    # "line":Ljava/lang/String;
    .end local v14    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v18    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v19    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_2
    goto :goto_0

    .line 711
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCloudUpdateFlagSuccess: something wrong db not foundable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 713
    :goto_0
    if-eqz v12, :cond_4

    invoke-static {v13, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 714
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_4
    return-void

    .line 677
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 713
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_5

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_5
    throw v2
.end method

.method public onNmsEventChangedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    .locals 27
    .param p1, "smsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 308
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjBufferDbSmsAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    nop

    .line 310
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 309
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 311
    .local v12, "bufferDbid":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v14, v0

    .line 312
    .local v14, "_id":J
    nop

    .line 313
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 312
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v16

    .line 314
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 315
    const-string/jumbo v8, "syncdirection"

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 314
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 316
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    nop

    .line 317
    const-string v1, "linenum"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 316
    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 318
    .local v18, "line":Ljava/lang/String;
    const-string v1, "date"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 319
    .local v6, "time":J
    const-string v1, "body"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 320
    .local v5, "body":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyChangedObj find bufferDB: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    const-string v3, "_bufferdbid=?"

    .line 324
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const/16 v19, 0x0

    aput-object v4, v2, v19

    move-object v4, v2

    .line 325
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 326
    .local v2, "cv":Landroid/content/ContentValues;
    iget-object v1, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->lastModSeq:Ljava/lang/Long;

    move-object/from16 v20, v3

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .local v20, "selectUpdate":Ljava/lang/String;
    const-string v3, "lastmodseq"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 327
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v3

    .line 328
    .local v3, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 329
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v19, v3

    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v19, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const-string/jumbo v3, "read"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 328
    .end local v19    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_0
    move-object/from16 v19, v3

    .line 331
    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v19    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_0
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    move-object v10, v2

    .end local v2    # "cv":Landroid/content/ContentValues;
    .local v10, "cv":Landroid/content/ContentValues;
    move v2, v3

    move-object/from16 v11, v20

    move-wide/from16 v25, v14

    move-object v14, v4

    move-object/from16 v15, v19

    move-wide/from16 v19, v25

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v20    # "selectUpdate":Ljava/lang/String;
    .local v11, "selectUpdate":Ljava/lang/String;
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    .local v15, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v19, "_id":J
    move-wide v3, v12

    move-object/from16 v21, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v21, "body":Ljava/lang/String;
    move-object/from16 v5, v17

    move-wide/from16 v22, v6

    .end local v6    # "time":J
    .local v22, "time":J
    move-object/from16 v6, v16

    move-object v7, v15

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v7

    .line 333
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_1

    .line 334
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 335
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 337
    :cond_1
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v10, v11, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 339
    const-wide/16 v0, 0x0

    cmp-long v0, v19, v0

    if-lez v0, :cond_2

    .line 340
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move-wide v2, v12

    move/from16 v6, p3

    move-object/from16 v24, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v24, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 343
    .end local v24    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_2
    move-object/from16 v24, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v24    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :goto_1
    return-void
.end method

.method public onNmsEventChangedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    .locals 27
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 228
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjSmsBufferDbAvailableUsingCorrTag()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 230
    .local v12, "bufferDbid":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v14, v0

    .line 231
    .local v14, "_id":J
    nop

    .line 232
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 231
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v16

    .line 233
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 234
    const-string/jumbo v8, "syncdirection"

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 233
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 235
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v1, "linenum"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 236
    .local v18, "line":Ljava/lang/String;
    const-string v1, "date"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 237
    .local v6, "time":J
    const-string v1, "body"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 238
    .local v5, "body":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyChangedObj find bufferDB: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    const-string v3, "_bufferdbid=?"

    .line 242
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    const/16 v19, 0x0

    aput-object v4, v2, v19

    move-object v4, v2

    .line 243
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 244
    .local v2, "cv":Landroid/content/ContentValues;
    iget-object v1, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->lastModSeq:Ljava/lang/Long;

    move-object/from16 v20, v3

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .local v20, "selectUpdate":Ljava/lang/String;
    const-string v3, "lastmodseq"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 245
    iget-object v1, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 246
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 245
    const-string/jumbo v3, "res_url"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    iget-object v1, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->parentFolder:Ljava/net/URL;

    .line 248
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 247
    const-string/jumbo v3, "parentfolder"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v3

    .line 250
    .local v3, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 251
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v19, v3

    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v19, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const-string/jumbo v3, "read"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 250
    .end local v19    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_0
    move-object/from16 v19, v3

    .line 253
    .end local v3    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v19    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_0
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    move-object v10, v2

    .end local v2    # "cv":Landroid/content/ContentValues;
    .local v10, "cv":Landroid/content/ContentValues;
    move v2, v3

    move-object/from16 v11, v20

    move-wide/from16 v25, v14

    move-object v14, v4

    move-object/from16 v15, v19

    move-wide/from16 v19, v25

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v20    # "selectUpdate":Ljava/lang/String;
    .local v11, "selectUpdate":Ljava/lang/String;
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    .local v15, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v19, "_id":J
    move-wide v3, v12

    move-object/from16 v21, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v21, "body":Ljava/lang/String;
    move-object/from16 v5, v17

    move-wide/from16 v22, v6

    .end local v6    # "time":J
    .local v22, "time":J
    move-object/from16 v6, v16

    move-object v7, v15

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v7

    .line 255
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_1

    .line 256
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 257
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 259
    :cond_1
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v10, v11, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 261
    const-wide/16 v0, 0x0

    cmp-long v0, v19, v0

    if-lez v0, :cond_2

    .line 262
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move-wide v2, v12

    move/from16 v6, p3

    move-object/from16 v24, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v24, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 265
    .end local v24    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_2
    move-object/from16 v24, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v24    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    :goto_1
    return-void
.end method

.method public onNmsEventDeletedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 24
    .param p1, "smsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 349
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjBufferDbSmsAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    nop

    .line 351
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 350
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 352
    .local v12, "bufferDbId":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v14, v0

    .line 353
    .local v14, "_id":J
    nop

    .line 354
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 353
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v16

    .line 355
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 356
    const-string/jumbo v8, "syncdirection"

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 355
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 357
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    nop

    .line 358
    const-string v1, "linenum"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 357
    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 359
    .local v18, "line":Ljava/lang/String;
    const-string v1, "date"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 360
    .local v6, "time":J
    const-string v1, "body"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 361
    .local v5, "body":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyDeletedObj find bufferDB: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    const-string v3, "_bufferdbid=?"

    .line 365
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    move-object v4, v1

    .line 366
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v2, v1

    .line 367
    .local v2, "cv":Landroid/content/ContentValues;
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v19, "selectUpdate":Ljava/lang/String;
    .local v20, "selectionArgsUpdate":[Ljava/lang/String;
    iget-wide v3, v11, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->lastModSeq:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v3, "lastmodseq"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 368
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    sget-object v21, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v4, v2

    .end local v2    # "cv":Landroid/content/ContentValues;
    .local v4, "cv":Landroid/content/ContentValues;
    move v2, v3

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-wide/from16 v19, v14

    move-object v14, v4

    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v20    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    .local v11, "selectionArgsUpdate":[Ljava/lang/String;
    .local v14, "cv":Landroid/content/ContentValues;
    .local v19, "_id":J
    move-wide v3, v12

    move-object v15, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v15, "body":Ljava/lang/String;
    move-object/from16 v5, v17

    move-wide/from16 v22, v6

    .end local v6    # "time":J
    .local v22, "time":J
    move-object/from16 v6, v16

    move-object/from16 v7, v21

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v7

    .line 370
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_0

    .line 371
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v14, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 372
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 375
    :cond_0
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v14, v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 377
    const-wide/16 v0, 0x0

    cmp-long v0, v19, v0

    if-lez v0, :cond_1

    .line 378
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move-wide v2, v12

    move/from16 v6, p3

    move-object/from16 v21, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v21, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_0

    .line 381
    .end local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_1
    move-object/from16 v21, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    :goto_0
    return-void
.end method

.method public onNmsEventDeletedObjSmsBufferDbAvailableUsingCorrTag(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 24
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 271
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjSmsBufferDbAvailableUsingCorrTag()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v12, v0

    .line 273
    .local v12, "bufferDbid":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v14, v0

    .line 274
    .local v14, "_id":J
    nop

    .line 275
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 274
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v16

    .line 276
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 277
    const-string/jumbo v8, "syncdirection"

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 276
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 278
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v1, "linenum"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 279
    .local v18, "line":Ljava/lang/String;
    const-string v1, "date"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 280
    .local v6, "time":J
    const-string v1, "body"

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 281
    .local v5, "body":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyChangedObj find bufferDB: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v11, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " time: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " body:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    const-string v3, "_bufferdbid=?"

    .line 285
    .local v3, "selectUpdate":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    invoke-static {v12, v13}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    aput-object v2, v1, v4

    move-object v4, v1

    .line 286
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v2, v1

    .line 287
    .local v2, "cv":Landroid/content/ContentValues;
    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .end local v3    # "selectUpdate":Ljava/lang/String;
    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v19, "selectUpdate":Ljava/lang/String;
    .local v20, "selectionArgsUpdate":[Ljava/lang/String;
    iget-wide v3, v11, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->lastModSeq:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v3, "lastmodseq"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 288
    iget-object v1, v11, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 289
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 288
    const-string/jumbo v3, "res_url"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    sget-object v21, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v4, v2

    .end local v2    # "cv":Landroid/content/ContentValues;
    .local v4, "cv":Landroid/content/ContentValues;
    move v2, v3

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-wide/from16 v19, v14

    move-object v14, v4

    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v20    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    .local v11, "selectionArgsUpdate":[Ljava/lang/String;
    .local v14, "cv":Landroid/content/ContentValues;
    .local v19, "_id":J
    move-wide v3, v12

    move-object v15, v5

    .end local v5    # "body":Ljava/lang/String;
    .local v15, "body":Ljava/lang/String;
    move-object/from16 v5, v17

    move-wide/from16 v22, v6

    .end local v6    # "time":J
    .local v22, "time":J
    move-object/from16 v6, v16

    move-object/from16 v7, v21

    invoke-virtual/range {v1 .. v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v7

    .line 292
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_0

    .line 293
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v14, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 294
    iget-object v1, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v14, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 296
    :cond_0
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v14, v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 298
    const-wide/16 v0, 0x0

    cmp-long v0, v19, v0

    if-lez v0, :cond_1

    .line 299
    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x0

    move-object/from16 v0, p0

    move-object v1, v7

    move-wide v2, v12

    move/from16 v6, p3

    move-object/from16 v21, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v21, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v7, v18

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_0

    .line 302
    .end local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_1
    move-object/from16 v21, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :goto_0
    return-void
.end method

.method public onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 5
    .param p1, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1069
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotificationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 1071
    .local v0, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v1, :cond_2

    .line 1072
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 1073
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v2, v2, v1

    .line 1074
    .local v2, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    if-eqz v3, :cond_0

    .line 1075
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: changed Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1076
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->updateCorrelationTagExtendedChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 1077
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    invoke-direct {p0, v3, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1079
    :cond_0
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    if-eqz v3, :cond_1

    .line 1080
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: deleted Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1081
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 1072
    .end local v2    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1085
    .end local v1    # "i":I
    :cond_2
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 1086
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1088
    :cond_3
    return-void
.end method

.method public onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V
    .locals 22
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .param p2, "mIsGoforwardSync"    # Z

    .line 588
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    const/4 v1, 0x0

    .line 590
    .local v1, "origDirection":I
    const/4 v2, 0x0

    .line 591
    .local v2, "origAction":I
    const/4 v3, 0x0

    .line 592
    .local v3, "line":Ljava/lang/String;
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-wide v5, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-virtual {v0, v4, v5, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v4

    .line 594
    .local v4, "cursor":Landroid/database/Cursor;
    const-string/jumbo v0, "syncaction"

    const-string/jumbo v5, "syncdirection"

    if-eqz v4, :cond_0

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 595
    nop

    .line 596
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 595
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v1, v6

    .line 597
    nop

    .line 598
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 597
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v2, v6

    .line 599
    const-string v6, "linenum"

    .line 600
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 599
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v6

    move v12, v1

    move v13, v2

    move-object v14, v3

    goto :goto_0

    .line 592
    :catchall_0
    move-exception v0

    move v5, v2

    move v2, v1

    move-object v1, v0

    .end local v1    # "origDirection":I
    .end local v2    # "origAction":I
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 602
    .local v2, "origDirection":I
    .restart local v3    # "line":Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .local v5, "origAction":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    .end local v5    # "origAction":I
    .restart local v1    # "origDirection":I
    .local v2, "origAction":I
    :cond_0
    move v12, v1

    move v13, v2

    move-object v14, v3

    .end local v1    # "origDirection":I
    .end local v2    # "origAction":I
    .end local v3    # "line":Ljava/lang/String;
    .local v12, "origDirection":I
    .local v13, "origAction":I
    .local v14, "line":Ljava/lang/String;
    :goto_0
    if-eqz v4, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 603
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_1
    iget-object v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    iget-wide v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    .line 605
    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v19

    .line 606
    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v20

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 603
    move/from16 v16, v1

    move-wide/from16 v17, v2

    move-object/from16 v21, v4

    invoke-virtual/range {v15 .. v21}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v15

    .line 607
    .local v15, "setParam":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v9, v1

    .line 608
    .local v9, "cv":Landroid/content/ContentValues;
    iget v1, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    .line 609
    iget-wide v1, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTelephonyRowId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v9, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 611
    :cond_2
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 612
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 613
    const-string v0, "_bufferdbid=?"

    .line 614
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-wide v3, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    move-object v8, v1

    .line 615
    .local v8, "selectionArgs":[Ljava/lang/String;
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    invoke-virtual {v1, v2, v9, v0, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 616
    iget-wide v3, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    iget v5, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-boolean v6, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mIsFT:Z

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object v2, v15

    move/from16 v7, p2

    move-object/from16 v17, v8

    .end local v8    # "selectionArgs":[Ljava/lang/String;
    .local v17, "selectionArgs":[Ljava/lang/String;
    move-object v8, v14

    move-object/from16 v18, v9

    .end local v9    # "cv":Landroid/content/ContentValues;
    .local v18, "cv":Landroid/content/ContentValues;
    move-object/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 618
    return-void
.end method

.method public onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V
    .locals 4
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 621
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetchFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 622
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateAppFetchingFailed(IJ)V

    .line 623
    return-void
.end method

.method public queryAllSMSfromTelephony()Landroid/database/Cursor;
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryAllSMSfromTelephony()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryDeltaSMSfromTelephony()Landroid/database/Cursor;
    .locals 1

    .line 498
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryDeltaSMSfromTelephony()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "resurl"    # Ljava/lang/String;

    .line 478
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public querySMSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "tableIndex"    # I
    .param p2, "syncDirection"    # Ljava/lang/String;

    .line 490
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryMessageBySyncDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public querySMSMessagesToUpload()Landroid/database/Cursor;
    .locals 1

    .line 474
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->querySMSMessagesToUpload()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToCloudUnsyncedSms()Landroid/database/Cursor;
    .locals 1

    .line 466
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryToCloudUnsyncedSms()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToDeviceUnsyncedSms()Landroid/database/Cursor;
    .locals 1

    .line 470
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryToDeviceUnsyncedSms()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "correlationTag"    # Ljava/lang/String;

    .line 486
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->searchUnSyncedSMSBufferUsingCorrelationTag(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public syncReadSmsFromTelephony()V
    .locals 8

    .line 502
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 503
    .local v0, "updatelist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->queryReadSMSfromTelephony()Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v1, "cssms":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 504
    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 505
    const-string v3, "_id"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 503
    :catchall_0
    move-exception v2

    .end local v0    # "updatelist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v1    # "cssms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 507
    .restart local v0    # "updatelist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v1    # "cssms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    :catchall_1
    move-exception v3

    :try_start_3
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "updatelist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    throw v3

    .restart local v0    # "updatelist":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    :cond_0
    :goto_0
    if-eqz v1, :cond_1

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 510
    .end local v1    # "cssms":Landroid/database/Cursor;
    :cond_1
    goto :goto_1

    .line 507
    :catch_0
    move-exception v1

    .line 508
    .local v1, "e0":Ljava/lang/Exception;
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "exception needs to catch for DB issues: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 511
    .end local v1    # "e0":Ljava/lang/Exception;
    :goto_1
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 512
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 513
    .local v2, "cv":Landroid/content/ContentValues;
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "syncdirection"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 514
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string/jumbo v4, "syncaction"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 515
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "read"

    invoke-virtual {v2, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 516
    const-string v4, "_id=? AND read=? AND syncaction<>? AND syncaction<>?"

    .line 519
    .local v4, "select":Ljava/lang/String;
    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    .line 520
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    const/4 v3, 0x2

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 521
    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    const/4 v3, 0x3

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 522
    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    move-object v3, v5

    .line 523
    .local v3, "selectionArgs":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;

    iget v6, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->mDbTableContractIndex:I

    invoke-virtual {v5, v6, v2, v4, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SmsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 511
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "selectionArgs":[Ljava/lang/String;
    .end local v4    # "select":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 525
    .end local v1    # "i":I
    :cond_2
    return-void
.end method

.method public updateCorrelationTagObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V
    .locals 6
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 1048
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateCorrelationTagObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    :try_start_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    .line 1052
    .local v0, "body":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1053
    .local v1, "address":Ljava/lang/String;
    const-string v3, "IN"

    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1054
    const/4 v3, 0x1

    .line 1055
    .local v3, "type":I
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->FROM:Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/utils/Util;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v1, v4

    goto :goto_0

    .line 1057
    .end local v3    # "type":I
    :cond_0
    const/4 v3, 0x2

    .line 1058
    .restart local v3    # "type":I
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TO:Ljava/util/ArrayList;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/utils/Util;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v1, v4

    .line 1060
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    .line 1061
    invoke-interface {v4, v1, v3, v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getSmsHashTagOrCorrelationTag(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1062
    .local v4, "hash":Ljava/lang/String;
    iput-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1065
    .end local v0    # "body":Ljava/lang/String;
    .end local v1    # "address":Ljava/lang/String;
    .end local v3    # "type":I
    .end local v4    # "hash":Ljava/lang/String;
    goto :goto_1

    .line 1063
    :catch_0
    move-exception v0

    .line 1064
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1066
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_1
    return-void
.end method
