.class public Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
.super Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;
.source "CallLogScheduler.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

.field private final mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 117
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

    .line 38
    const-class v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rule"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
    .param p3, "builder"    # Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;
    .param p4, "deviceDataListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;
    .param p5, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;
    .param p6, "looper"    # Landroid/os/Looper;

    .line 47
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    .line 48
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 49
    new-instance v0, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-direct {v0, p1, p5}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    .line 50
    const/16 v0, 0x10

    iput v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    .line 51
    return-void
.end method

.method private deleteCallLog(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 21
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .param p2, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 90
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mRowId:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogBufferDBwithAppId(J)Landroid/database/Cursor;

    move-result-object v12

    .line 91
    .local v12, "cs":Landroid/database/Cursor;
    if-eqz v12, :cond_1

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 92
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v2

    .line 93
    .local v13, "cv":Landroid/content/ContentValues;
    nop

    .line 94
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 93
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 95
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 96
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 95
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v18

    .line 97
    .local v18, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "_bufferdbid"

    .line 98
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 97
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 99
    .local v16, "bufferDbId":J
    iget-object v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    sget-object v20, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual/range {v14 .. v20}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v14, v2

    .line 102
    .local v14, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 103
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v13, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 104
    const-string v0, "_bufferdbid=?"

    .line 105
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    move-object v15, v2

    .line 106
    .local v15, "selectionArgs":[Ljava/lang/String;
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    invoke-virtual {v2, v3, v13, v0, v15}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 108
    const-string v2, "linenum"

    .line 109
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 108
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 110
    .local v8, "line":Ljava/lang/String;
    iget-boolean v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-ne v2, v1, :cond_0

    .line 111
    iget v5, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object v2, v14

    move-wide/from16 v3, v16

    move-object/from16 v9, p2

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 114
    .end local v0    # "select":Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v14    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v15    # "selectionArgs":[Ljava/lang/String;
    .end local v16    # "bufferDbId":J
    .end local v18    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v19    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_0
    goto :goto_0

    .line 115
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "deletecalllog found no record"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    :goto_0
    if-eqz v12, :cond_2

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 118
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 90
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local p2    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 117
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .restart local p2    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_3

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v2
.end method

.method private handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 223
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyChangedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .local v0, "summaryCs":Landroid/database/Cursor;
    const/4 v1, 0x0

    .line 253
    if-eqz v0, :cond_1

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 254
    const-string/jumbo v2, "syncaction"

    .line 255
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 254
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 256
    .local v2, "status":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    .line 257
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "this is a deleted object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 264
    :try_start_2
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    .line 258
    return-void

    .line 260
    :cond_0
    :try_start_3
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 261
    .end local v2    # "status":I
    goto :goto_0

    .line 262
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onNmsEventChangedObjSummaryDbNotAvailableUsingUrl(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 264
    :goto_0
    if-eqz v0, :cond_2

    :try_start_4
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0

    .line 267
    .end local v0    # "summaryCs":Landroid/database/Cursor;
    :cond_2
    goto :goto_1

    .line 252
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 264
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_3

    :try_start_6
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :cond_3
    throw v2
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_0

    .end local v0    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catch_0
    move-exception v0

    .line 265
    .local v0, "e0":Ljava/lang/NullPointerException;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NullPointerException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 268
    .end local v0    # "e0":Ljava/lang/NullPointerException;
    :goto_1
    return-void
.end method

.method private handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 271
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyDeletedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v1, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 299
    .local v0, "summaryCs":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 300
    const-string/jumbo v2, "syncaction"

    .line 301
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 300
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 302
    .local v2, "status":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    if-eq v2, v3, :cond_1

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 303
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 307
    :cond_0
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 308
    .end local v2    # "status":I
    goto :goto_1

    .line 304
    .restart local v2    # "status":I
    :cond_1
    :goto_0
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "this is a deleted object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 311
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 305
    return-void

    .line 309
    .end local v2    # "status":I
    :cond_2
    :try_start_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->onNmsEventDeletedObjSummaryDbNotAvailableUsingUrl(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 311
    :goto_1
    if-eqz v0, :cond_3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 312
    .end local v0    # "summaryCs":Landroid/database/Cursor;
    :cond_3
    return-void

    .line 298
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 311
    .restart local v0    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_4

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_4
    throw v2
.end method

.method private onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 12
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 316
    const-string v0, "CALLLOGDATA"

    const-string/jumbo v1, "seen"

    .line 317
    const-string v2, "messagetype"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 316
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 318
    .local v2, "type":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 320
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 319
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 321
    .local v3, "clgCs":Landroid/database/Cursor;
    if-eqz v3, :cond_1

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 322
    const-string v4, "_bufferdbid"

    .line 323
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 322
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 324
    .local v4, "rowid":I
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 325
    .local v5, "seen":I
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget-object v7, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v6

    .line 326
    .local v6, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    const/4 v7, 0x1

    if-eq v5, v7, :cond_0

    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 328
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 329
    .local v8, "cv":Landroid/content/ContentValues;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 330
    const-string/jumbo v1, "syncaction"

    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 331
    const-string/jumbo v1, "syncdirection"

    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 332
    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 331
    invoke-virtual {v8, v1, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 333
    const-string v1, "_bufferdbid=?"

    .line 334
    .local v1, "selection":Ljava/lang/String;
    new-array v7, v7, [Ljava/lang/String;

    const/4 v9, 0x0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v7, v9

    .line 335
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    const/16 v10, 0x10

    invoke-virtual {v9, v10, v8, v1, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 337
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    int-to-long v10, v4

    invoke-virtual {v9, v0, v0, v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->notifyApplication(Ljava/lang/String;Ljava/lang/String;J)V

    .line 341
    .end local v1    # "selection":Ljava/lang/String;
    .end local v4    # "rowid":I
    .end local v5    # "seen":I
    .end local v6    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "cv":Landroid/content/ContentValues;
    :cond_0
    goto :goto_0

    .line 342
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(), unexpected result"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    :goto_0
    if-eqz v3, :cond_2

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 345
    .end local v3    # "clgCs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 319
    .restart local v3    # "clgCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "type":I
    .end local v3    # "clgCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 344
    .restart local v2    # "type":I
    .restart local v3    # "clgCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_1
    move-exception v1

    if-eqz v3, :cond_3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v1
.end method

.method private onNmsEventChangedObjSummaryDbNotAvailableUsingUrl(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 380
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjSummaryDbNotAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/16 v1, 0x10

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventChangedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;I)J

    .line 382
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 383
    .local v0, "line":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->insertNewCallLogUsingChangedObject(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Ljava/lang/String;)J

    move-result-wide v1

    .line 386
    .local v1, "rowId":J
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    const-string v4, "CALLLOGDATA"

    invoke-virtual {v3, v4, v4, v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->notifyApplication(Ljava/lang/String;Ljava/lang/String;J)V

    .line 388
    return-void
.end method

.method private onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 11
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 349
    const-string v0, "CALLLOGDATA"

    const-string/jumbo v1, "syncaction"

    .line 350
    const-string v2, "messagetype"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 349
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 351
    .local v2, "type":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onNmsEventDeletedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 353
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 352
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 354
    .local v3, "clgCs":Landroid/database/Cursor;
    if-eqz v3, :cond_1

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 355
    const-string v4, "_bufferdbid"

    .line 356
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 355
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 357
    .local v4, "rowid":I
    nop

    .line 358
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 357
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 359
    .local v5, "action":I
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    if-eq v6, v5, :cond_0

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 360
    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    if-eq v6, v5, :cond_0

    .line 361
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 362
    .local v6, "cv":Landroid/content/ContentValues;
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v1, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 363
    const-string/jumbo v1, "syncdirection"

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 364
    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 363
    invoke-virtual {v6, v1, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 365
    const-string v1, "_bufferdbid=?"

    .line 366
    .local v1, "selection":Ljava/lang/String;
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    .line 367
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    const/16 v9, 0x10

    invoke-virtual {v8, v9, v6, v1, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 369
    iget-object v8, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    int-to-long v9, v4

    invoke-virtual {v8, v0, v0, v9, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->notifyApplication(Ljava/lang/String;Ljava/lang/String;J)V

    .line 373
    .end local v1    # "selection":Ljava/lang/String;
    .end local v4    # "rowid":I
    .end local v5    # "action":I
    .end local v6    # "cv":Landroid/content/ContentValues;
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 374
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjSummaryDbAvailableUsingUrl(), unexpected result"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 376
    :goto_0
    if-eqz v3, :cond_2

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 377
    .end local v3    # "clgCs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 352
    .restart local v3    # "clgCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "type":I
    .end local v3    # "clgCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 376
    .restart local v2    # "type":I
    .restart local v3    # "clgCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v1

    if-eqz v3, :cond_3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v1
.end method

.method private onNmsEventDeletedObjSummaryDbNotAvailableUsingUrl(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 2
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 391
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjSummaryDbNotAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/16 v1, 0x10

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventDeletedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;I)J

    .line 393
    return-void
.end method

.method private readCallLog(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 21
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .param p2, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 121
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mRowId:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogBufferDBwithAppId(J)Landroid/database/Cursor;

    move-result-object v12

    .line 122
    .local v12, "cs":Landroid/database/Cursor;
    if-eqz v12, :cond_1

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 123
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v2

    .line 124
    .local v13, "cv":Landroid/content/ContentValues;
    const-string v2, "_bufferdbid"

    .line 125
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 124
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v16

    .line 126
    .local v16, "bufferDbId":J
    nop

    .line 127
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 126
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 128
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 129
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 128
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v18

    .line 130
    .local v18, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "linenum"

    .line 131
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 130
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 132
    .local v8, "line":Ljava/lang/String;
    iget-object v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    sget-object v20, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Read:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual/range {v14 .. v20}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v14, v2

    .line 135
    .local v14, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 136
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v13, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 137
    const-string v0, "_bufferdbid=?"

    .line 138
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    move-object v15, v2

    .line 139
    .local v15, "selectionArgs":[Ljava/lang/String;
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    invoke-virtual {v2, v3, v13, v0, v15}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 141
    iget-boolean v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-ne v2, v1, :cond_0

    .line 142
    iget v5, v11, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object v2, v14

    move-wide/from16 v3, v16

    move-object/from16 v9, p2

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 145
    .end local v0    # "select":Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v14    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v15    # "selectionArgs":[Ljava/lang/String;
    .end local v16    # "bufferDbId":J
    .end local v18    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v19    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_0
    goto :goto_0

    .line 146
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "readcalllog found no record"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    :goto_0
    if-eqz v12, :cond_2

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 149
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 121
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .end local p2    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 148
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .restart local p2    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_3

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v2
.end method


# virtual methods
.method public handleNormalSyncDownloadedCallLog(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 396
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNormalSyncDownloadedCallLog: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    return-void
.end method

.method public handleObjectCallLogMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 34
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 152
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    const-string v2, "CALLLOGDATA"

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleObjectCallLogMessageCloudSearch: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    const-wide/16 v12, -0x1

    .line 163
    .local v12, "rowId":J
    :try_start_0
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v14, v3

    .line 164
    .local v14, "cs":Landroid/database/Cursor;
    :try_start_1
    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v9, v3

    .line 165
    .local v9, "line":Ljava/lang/String;
    if-eqz v14, :cond_4

    invoke-interface {v14}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 166
    const-string v2, "_bufferdbid"

    .line 167
    invoke-interface {v14, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 166
    invoke-interface {v14, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    int-to-long v7, v2

    .line 168
    .local v7, "bufferid":J
    const-string v2, "_id"

    invoke-interface {v14, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v14, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    move v6, v2

    .line 169
    .local v6, "_id":I
    nop

    .line 170
    invoke-interface {v14, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v14, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 169
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v21

    .line 171
    .local v21, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 172
    invoke-interface {v14, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v14, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 171
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v20

    .line 173
    .local v20, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleObjectCallLogMessageCloudSearch: callog found: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    const-string v2, "_bufferdbid=?"

    move-object v5, v2

    .line 175
    .local v5, "selectUpdate":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v4, v2, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v16

    const/4 v15, 0x0

    aput-object v16, v4, v15

    .line 176
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v16, Landroid/content/ContentValues;

    invoke-direct/range {v16 .. v16}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v29, v16

    .line 177
    .local v29, "cv":Landroid/content/ContentValues;
    const-string/jumbo v3, "seen"

    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget-object v15, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlagList:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v2, v15}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->getIfSeenValueUsingFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v15, v29

    .end local v29    # "cv":Landroid/content/ContentValues;
    .local v15, "cv":Landroid/content/ContentValues;
    invoke-virtual {v15, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 178
    const-string v2, "answeredby"

    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-wide/from16 v30, v12

    .end local v12    # "rowId":J
    .local v30, "rowId":J
    :try_start_2
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlagList:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 179
    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->getIfAnsweredValueUsingFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 178
    invoke-virtual {v15, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 180
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v12, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v3, v12}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 182
    .local v2, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const/4 v3, 0x0

    iput-boolean v3, v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    .line 183
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 184
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    sget-object v22, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v16, v3

    move/from16 v17, v12

    move-wide/from16 v18, v7

    invoke-virtual/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v3

    move-object v2, v3

    move-object v12, v2

    goto :goto_0

    .line 186
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3, v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 187
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    sget-object v28, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v22, v3

    move/from16 v23, v12

    move-wide/from16 v24, v7

    move-object/from16 v26, v20

    move-object/from16 v27, v21

    invoke-virtual/range {v22 .. v28}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v3

    move-object v2, v3

    move-object v12, v2

    goto :goto_0

    .line 189
    :cond_1
    const/4 v3, 0x1

    if-ge v6, v3, :cond_2

    .line 190
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    sget-object v28, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v22, v3

    move/from16 v23, v12

    move-wide/from16 v24, v7

    move-object/from16 v26, v20

    move-object/from16 v27, v21

    invoke-virtual/range {v22 .. v28}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v3

    move-object v2, v3

    move-object v12, v2

    goto :goto_0

    .line 189
    :cond_2
    move-object v12, v2

    .line 194
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v12, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    iget-boolean v2, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_3

    .line 195
    iget-object v2, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v15, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 196
    iget-object v1, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v15, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 197
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    const/16 v1, 0x10

    invoke-virtual {v0, v1, v15, v5, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 199
    iget v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v32, v4

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v32, "selectionArgsUpdate":[Ljava/lang/String;
    move-wide v3, v7

    move-object/from16 v33, v5

    .end local v5    # "selectUpdate":Ljava/lang/String;
    .local v33, "selectUpdate":Ljava/lang/String;
    move v5, v0

    move v0, v6

    .end local v6    # "_id":I
    .local v0, "_id":I
    move v6, v13

    move-wide/from16 v18, v7

    .end local v7    # "bufferid":J
    .local v18, "bufferid":J
    move/from16 v7, v16

    move-object v8, v9

    move-object v13, v9

    .end local v9    # "line":Ljava/lang/String;
    .local v13, "line":Ljava/lang/String;
    move-object/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 202
    .end local v0    # "_id":I
    .end local v13    # "line":Ljava/lang/String;
    .end local v18    # "bufferid":J
    .end local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v33    # "selectUpdate":Ljava/lang/String;
    .restart local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v5    # "selectUpdate":Ljava/lang/String;
    .restart local v6    # "_id":I
    .restart local v7    # "bufferid":J
    .restart local v9    # "line":Ljava/lang/String;
    :cond_3
    move-object/from16 v32, v4

    move-object/from16 v33, v5

    move v0, v6

    move-wide/from16 v18, v7

    move-object v13, v9

    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v5    # "selectUpdate":Ljava/lang/String;
    .end local v6    # "_id":I
    .end local v7    # "bufferid":J
    .end local v9    # "line":Ljava/lang/String;
    .restart local v0    # "_id":I
    .restart local v13    # "line":Ljava/lang/String;
    .restart local v18    # "bufferid":J
    .restart local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v33    # "selectUpdate":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v2, "flagSet.mIsChanged: false - don\'t update sync action & direction"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    move-object/from16 v3, v32

    move-object/from16 v2, v33

    const/16 v4, 0x10

    .end local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v33    # "selectUpdate":Ljava/lang/String;
    .local v2, "selectUpdate":Ljava/lang/String;
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    invoke-virtual {v1, v4, v15, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 206
    .end local v0    # "_id":I
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v12    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v15    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferid":J
    .end local v20    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v21    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_1
    move-wide/from16 v12, v30

    goto :goto_2

    .line 165
    .end local v13    # "line":Ljava/lang/String;
    .end local v30    # "rowId":J
    .restart local v9    # "line":Ljava/lang/String;
    .local v12, "rowId":J
    :cond_4
    move-wide/from16 v30, v12

    move-object v13, v9

    .line 207
    .end local v9    # "line":Ljava/lang/String;
    .end local v12    # "rowId":J
    .restart local v13    # "line":Ljava/lang/String;
    .restart local v30    # "rowId":J
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleObjectCallLogMessageCloudSearch: call log not found: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/16 v1, 0x10

    invoke-virtual {v0, v11, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 210
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual {v0, v11, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->insertCallLogMessageUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-wide v3, v0

    .line 211
    .end local v30    # "rowId":J
    .local v3, "rowId":J
    :try_start_3
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual {v0, v2, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->notifyApplication(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-wide v12, v3

    .line 216
    .end local v3    # "rowId":J
    .end local v13    # "line":Ljava/lang/String;
    .restart local v12    # "rowId":J
    :goto_2
    if-eqz v14, :cond_5

    const/4 v0, 0x0

    :try_start_4
    invoke-static {v0, v14}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0

    .line 218
    .end local v14    # "cs":Landroid/database/Cursor;
    :cond_5
    goto :goto_5

    .line 163
    .end local v12    # "rowId":J
    .restart local v3    # "rowId":J
    .restart local v14    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-wide v12, v3

    goto :goto_3

    .end local v3    # "rowId":J
    .restart local v30    # "rowId":J
    :catchall_1
    move-exception v0

    move-object v1, v0

    move-wide/from16 v12, v30

    goto :goto_3

    .end local v30    # "rowId":J
    .restart local v12    # "rowId":J
    :catchall_2
    move-exception v0

    move-wide/from16 v30, v12

    move-object v1, v0

    .end local v12    # "rowId":J
    .end local v14    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :goto_3
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 216
    .restart local v12    # "rowId":J
    .restart local v14    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_3
    move-exception v0

    move-object v2, v0

    if-eqz v14, :cond_6

    :try_start_6
    invoke-static {v1, v14}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v12    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :cond_6
    throw v2
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_0

    .end local v14    # "cs":Landroid/database/Cursor;
    .restart local v12    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-wide/from16 v30, v12

    .line 217
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_4
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nullpointer exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_5
    return-wide v12
.end method

.method public notifyMsgAppDeleteFail(IJLjava/lang/String;)V
    .locals 5
    .param p1, "dbIndex"    # I
    .param p2, "bufferDbId"    # J
    .param p4, "line"    # Ljava/lang/String;

    .line 435
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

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

    .line 436
    invoke-static {p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 435
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    .line 438
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 439
    .local v0, "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    .line 440
    .local v1, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v3, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 442
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 444
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    .line 442
    const-string v4, "CALLLOGDATA"

    invoke-interface {v2, v4, v4, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyAppCloudDeleteFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    .end local v0    # "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    .end local v1    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_0
    return-void
.end method

.method public onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .param p2, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 76
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAppOperationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag:[I

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->deleteCallLog(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 83
    goto :goto_0

    .line 79
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->readCallLog(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 80
    nop

    .line 87
    :goto_0
    return-void
.end method

.method public onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 25
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 455
    move-object/from16 v10, p0

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCloudUpdateFlagSuccess: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 457
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 456
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .line 458
    .local v12, "cs":Landroid/database/Cursor;
    if-eqz v12, :cond_4

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 459
    nop

    .line 460
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 459
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v2

    move-object v9, v2

    .line 461
    .local v9, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 462
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 461
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 463
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "linenum"

    .line 464
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 463
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 466
    .local v8, "line":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 467
    iget-object v13, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    .line 468
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v19, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 467
    move-wide v15, v2

    move-object/from16 v18, v9

    invoke-virtual/range {v13 .. v19}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v13, v2

    .local v2, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_0

    .line 470
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 471
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    .line 472
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v24, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 471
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

    .line 475
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_1
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 476
    .restart local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudUpdateFlagSuccess: something wrong not processed cloud callback"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v13, v2

    .line 479
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v13, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    iget-boolean v2, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_2

    .line 480
    const-string v2, "_bufferdbid=?"

    .line 481
    .local v2, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 482
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v5

    iget-wide v5, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 481
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 483
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 484
    .local v4, "cv":Landroid/content/ContentValues;
    iget-object v5, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 485
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 486
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 489
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v4    # "cv":Landroid/content/ContentValues;
    :cond_2
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 490
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-wide v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 491
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 490
    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v7, p2

    move-object v14, v9

    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v14, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move-object v9, v0

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 489
    .end local v14    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_3
    move-object v14, v9

    .line 494
    .end local v8    # "line":Ljava/lang/String;
    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v13    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :goto_1
    goto :goto_2

    .line 495
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCloudUpdateFlagSuccess: something wrong db not foundable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 497
    :goto_2
    if-eqz v12, :cond_5

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 498
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_5
    return-void

    .line 456
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 497
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_6

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v2
.end method

.method public onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 5
    .param p1, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 54
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotificationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 56
    .local v0, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v1, :cond_2

    .line 57
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 58
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v2, v2, v1

    .line 59
    .local v2, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    if-eqz v3, :cond_0

    .line 60
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: changed Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 63
    :cond_0
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    if-eqz v3, :cond_1

    .line 64
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: deleted Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 57
    .end local v2    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 69
    .end local v1    # "i":I
    :cond_2
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 70
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 72
    :cond_3
    return-void
.end method

.method public onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V
    .locals 22
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .param p2, "mIsGoforwardSync"    # Z

    .line 401
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    const/4 v1, 0x0

    .line 403
    .local v1, "origDirection":I
    const/4 v2, 0x0

    .line 404
    .local v2, "origAction":I
    const/4 v3, 0x0

    .line 405
    .local v3, "line":Ljava/lang/String;
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-wide v5, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-virtual {v0, v4, v5, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v4

    .line 406
    .local v4, "cursor":Landroid/database/Cursor;
    const-string/jumbo v0, "syncaction"

    const-string/jumbo v5, "syncdirection"

    if-eqz v4, :cond_0

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 407
    nop

    .line 408
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 407
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v1, v6

    .line 409
    nop

    .line 410
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 409
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v2, v6

    .line 411
    const-string v6, "linenum"

    .line 412
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 411
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v6

    move v13, v1

    move v14, v2

    move-object v12, v3

    goto :goto_0

    .line 405
    :catchall_0
    move-exception v0

    move v5, v2

    move v2, v1

    move-object v1, v0

    .end local v1    # "origDirection":I
    .end local v2    # "origAction":I
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 414
    .local v2, "origDirection":I
    .restart local v3    # "line":Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .local v5, "origAction":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    .end local v5    # "origAction":I
    .restart local v1    # "origDirection":I
    .local v2, "origAction":I
    :cond_0
    move v13, v1

    move v14, v2

    move-object v12, v3

    .end local v1    # "origDirection":I
    .end local v2    # "origAction":I
    .end local v3    # "line":Ljava/lang/String;
    .local v12, "line":Ljava/lang/String;
    .local v13, "origDirection":I
    .local v14, "origAction":I
    :goto_0
    if-eqz v4, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 415
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_1
    iget-object v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mDbTableContractIndex:I

    iget-wide v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    .line 417
    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v19

    .line 418
    invoke-static {v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v20

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 415
    move/from16 v16, v1

    move-wide/from16 v17, v2

    move-object/from16 v21, v4

    invoke-virtual/range {v15 .. v21}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v15

    .line 419
    .local v15, "setParam":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v9, v1

    .line 420
    .local v9, "cv":Landroid/content/ContentValues;
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 421
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 422
    iget-wide v0, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTelephonyRowId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "_id"

    invoke-virtual {v9, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 423
    const-string v0, "_bufferdbid=?"

    .line 424
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-wide v3, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    move-object v8, v1

    .line 425
    .local v8, "selectionArgs":[Ljava/lang/String;
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    iget v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    invoke-virtual {v1, v2, v9, v0, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 426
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
    move-object v8, v12

    move-object/from16 v18, v9

    .end local v9    # "cv":Landroid/content/ContentValues;
    .local v18, "cv":Landroid/content/ContentValues;
    move-object/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 428
    return-void
.end method

.method public queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 431
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->queryCallLogMessageBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public wipeOutData(ILjava/lang/String;)V
    .locals 1
    .param p1, "tableindex"    # I
    .param p2, "line"    # Ljava/lang/String;

    .line 450
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/CallLogQueryBuilder;->deleteAllUsingLineAndTableIndex(ILjava/lang/String;)V

    .line 451
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/CallLogScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->deleteAllUsingLineAndTableIndex(ILjava/lang/String;)V

    .line 452
    return-void
.end method
