.class public Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
.super Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;
.source "RcsScheduler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

.field private final mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

.field private mRcsDbSessionObserver:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

.field private final mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

.field private final mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 181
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

    .line 71
    const-class v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;Landroid/os/Looper;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rule"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
    .param p3, "builder"    # Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;
    .param p4, "deviceDataListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;
    .param p5, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;
    .param p6, "mmsScheduler"    # Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;
    .param p7, "smsScheduler"    # Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;
    .param p8, "looper"    # Landroid/os/Looper;

    .line 84
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p4

    move-object v4, p5

    move-object v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V

    .line 76
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mRcsDbSessionObserver:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

    .line 85
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 86
    new-instance v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-direct {v0, p1, p5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 87
    const/4 v0, 0x1

    iput v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    .line 88
    iput-object p6, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    .line 89
    iput-object p7, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    .line 91
    invoke-direct {p0, p8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->registerRcsDbSessionObserver(Landroid/os/Looper;)V

    .line 92
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 70
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;)Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;

    .line 70
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    return-object v0
.end method

.method private crossChangedObjectSearchLegacy(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;ZLcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)I
    .locals 3
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "isGoforward"    # Z
    .param p3, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1981
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "crossChangedObjectSearchLegacy()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1982
    iget-object v0, p3, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataType:Ljava/lang/String;

    const-string v1, "CHAT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_1

    .line 1983
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleCrossSearchChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1984
    const/4 v0, 0x3

    return v0

    .line 1985
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->handleCrossSearchChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1986
    return v1

    .line 1988
    :cond_1
    iget-object v0, p3, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataType:Ljava/lang/String;

    const-string v2, "FT"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1990
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->handleCrossSearchChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1991
    return v1

    .line 1994
    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private crossObjectSearchLegacy(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)I
    .locals 2
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "line"    # Ljava/lang/String;
    .param p3, "isGoforward"    # Z

    .line 1998
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "crossObjectSearchLegacy()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 2000
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->updateCorrelationTagObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)V

    .line 2002
    :cond_0
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->handleCrossSearchObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2004
    const/4 v0, 0x3

    return v0

    .line 2007
    :cond_1
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    .line 2008
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    .line 2009
    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->handleCrossSearchObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2010
    const/4 v0, 0x4

    return v0

    .line 2013
    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method private handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 16
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "downloadlist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .param p3, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1860
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyChangedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1889
    const/4 v11, 0x0

    .line 1890
    .local v11, "mIsGoforwardSync":Z
    iget-object v0, v10, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1891
    .local v12, "line":Ljava/lang/String;
    :try_start_0
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v1, v10, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v13, v0

    .line 1892
    .local v13, "summaryCs":Landroid/database/Cursor;
    const/4 v0, 0x0

    if-eqz v13, :cond_1

    :try_start_1
    invoke-interface {v13}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1893
    const-string/jumbo v1, "syncaction"

    .line 1894
    invoke-interface {v13, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 1893
    invoke-interface {v13, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 1895
    .local v1, "status":I
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    if-ne v1, v2, :cond_0

    .line 1896
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "this is a deleted object"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1930
    :try_start_2
    invoke-static {v0, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1897
    return-void

    .line 1899
    :cond_0
    :try_start_3
    invoke-direct {v9, v13, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V

    .line 1900
    .end local v1    # "status":I
    goto/16 :goto_1

    .line 1901
    :cond_1
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v10, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventChangedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;I)J

    move-result-wide v4

    .line 1903
    .local v4, "rowId":J
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 1904
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    move v14, v1

    .line 1906
    .local v14, "initSynStatuc":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "check initial sync status ::"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1907
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v1

    if-ne v14, v1, :cond_4

    .line 1908
    iget-object v1, v10, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    if-eqz v1, :cond_5

    .line 1909
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleCloudNotifyChangedObj RCS CloudUpdate: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v10, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1913
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, v10, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v1, v2, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v15, v1

    .line 1915
    .local v15, "csMms":Landroid/database/Cursor;
    if-eqz v15, :cond_2

    :try_start_4
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1916
    invoke-virtual {v9, v15, v10, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventChangedObjRcsBufferDbAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V

    goto :goto_0

    .line 1919
    :cond_2
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move v6, v11

    move-object v7, v12

    move-object/from16 v8, p3

    invoke-direct/range {v1 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleNotificationNmsEventUnavailableUsingCorrId(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;JZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1922
    :goto_0
    if-eqz v15, :cond_5

    :try_start_5
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    .line 1913
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v4    # "rowId":J
    .end local v11    # "mIsGoforwardSync":Z
    .end local v12    # "line":Ljava/lang/String;
    .end local v13    # "summaryCs":Landroid/database/Cursor;
    .end local v14    # "initSynStatuc":I
    .end local v15    # "csMms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1922
    .restart local v4    # "rowId":J
    .restart local v11    # "mIsGoforwardSync":Z
    .restart local v12    # "line":Ljava/lang/String;
    .restart local v13    # "summaryCs":Landroid/database/Cursor;
    .restart local v14    # "initSynStatuc":I
    .restart local v15    # "csMms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v15, :cond_3

    :try_start_7
    invoke-static {v1, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v11    # "mIsGoforwardSync":Z
    .end local v12    # "line":Ljava/lang/String;
    .end local v13    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :cond_3
    throw v2

    .line 1925
    .end local v15    # "csMms":Landroid/database/Cursor;
    .restart local v11    # "mIsGoforwardSync":Z
    .restart local v12    # "line":Ljava/lang/String;
    .restart local v13    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "initial sync not complete yet, buffer the NMS events until initial sync is finished"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 1930
    .end local v4    # "rowId":J
    .end local v14    # "initSynStatuc":I
    :cond_5
    :goto_1
    if-eqz v13, :cond_6

    :try_start_8
    invoke-static {v0, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_0

    .line 1932
    .end local v13    # "summaryCs":Landroid/database/Cursor;
    :cond_6
    goto :goto_2

    .line 1891
    .restart local v13    # "summaryCs":Landroid/database/Cursor;
    :catchall_2
    move-exception v0

    move-object v1, v0

    .end local v11    # "mIsGoforwardSync":Z
    .end local v12    # "line":Ljava/lang/String;
    .end local v13    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1930
    .restart local v11    # "mIsGoforwardSync":Z
    .restart local v12    # "line":Ljava/lang/String;
    .restart local v13    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :catchall_3
    move-exception v0

    move-object v2, v0

    if-eqz v13, :cond_7

    :try_start_a
    invoke-static {v1, v13}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v11    # "mIsGoforwardSync":Z
    .end local v12    # "line":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :cond_7
    throw v2
    :try_end_a
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_a} :catch_0

    .end local v13    # "summaryCs":Landroid/database/Cursor;
    .restart local v11    # "mIsGoforwardSync":Z
    .restart local v12    # "line":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :catch_0
    move-exception v0

    .line 1931
    .local v0, "e":Ljava/lang/NullPointerException;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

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

    .line 1933
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_2
    return-void
.end method

.method private handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 6
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 2017
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleCloudNotifyDeletedObj()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2044
    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2045
    .local v0, "line":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2046
    .local v1, "summaryCs":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2047
    const-string/jumbo v3, "syncaction"

    .line 2048
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 2047
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 2049
    .local v3, "status":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 2050
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "this is a deleted object"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2069
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2051
    return-void

    .line 2053
    :cond_0
    :try_start_1
    invoke-direct {p0, v1, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 2054
    .end local v3    # "status":I
    goto :goto_1

    .line 2055
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v4, 0x1

    invoke-virtual {v3, p1, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventDeletedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;I)J

    .line 2057
    iget-object v3, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 2058
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleCloudNotifyDeletedObj MMS RCS CloudUpdate: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2060
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v4, p1, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v3, v4, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2061
    .local v3, "csMms":Landroid/database/Cursor;
    if-eqz v3, :cond_2

    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2062
    const/4 v4, 0x0

    invoke-virtual {p0, v3, p1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventDeletedObjBufferDbRcsAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V

    goto :goto_0

    .line 2064
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "did not find buffer item to delete"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2066
    :goto_0
    if-eqz v3, :cond_4

    :try_start_3
    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 2060
    :catchall_0
    move-exception v2

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local v3    # "csMms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2066
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local v3    # "csMms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v4

    if-eqz v3, :cond_3

    :try_start_5
    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :cond_3
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 2069
    .end local v3    # "csMms":Landroid/database/Cursor;
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :cond_4
    :goto_1
    if-eqz v1, :cond_5

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2070
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    :cond_5
    return-void

    .line 2045
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    :catchall_2
    move-exception v2

    .end local v0    # "line":Ljava/lang/String;
    .end local v1    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 2069
    .restart local v0    # "line":Ljava/lang/String;
    .restart local v1    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_3
    move-exception v3

    if-eqz v1, :cond_6

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v3
.end method

.method private handleCloudNotifyGsoObject(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 16
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "downloadlist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .param p3, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1660
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "handleCloudNotifyGsoObject()"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1662
    const/4 v3, 0x0

    .line 1663
    .local v3, "mIsGoforwardSync":Z
    iget-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1665
    .local v10, "line":Ljava/lang/String;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    iget-object v4, v2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->querySummaryDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v11, v0

    .local v11, "summaryCs":Landroid/database/Cursor;
    const/4 v0, 0x0

    .line 1667
    if-eqz v11, :cond_1

    :try_start_1
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1668
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "is found"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1669
    const-string/jumbo v4, "syncaction"

    .line 1670
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 1669
    invoke-interface {v11, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1671
    .local v4, "status":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 1672
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "this is a deleted object"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1704
    :try_start_2
    invoke-static {v0, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1673
    return-void

    .line 1675
    :cond_0
    :try_start_3
    const-string v5, "_bufferdbid"

    invoke-interface {v11, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v11, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    int-to-long v5, v5

    .line 1676
    .local v5, "rowId":J
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "is found, rowId:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1678
    move-wide v12, v5

    .end local v4    # "status":I
    goto :goto_1

    .line 1679
    .end local v5    # "rowId":J
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "not found"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1680
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/16 v5, 0x22

    invoke-virtual {v4, v2, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertNmsEventChangedObjToSummaryDB(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;I)J

    move-result-wide v4

    .line 1682
    .local v4, "rowId":J
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "not found, insert to summary DB, rowId:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1683
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    .line 1684
    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v6

    .line 1686
    .local v6, "initSynStatuc":I
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "check initial sync status ::"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1687
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->INITIAL_SYNC_COMPLETE:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->getId()I

    move-result v7

    if-ne v6, v7, :cond_2

    .line 1688
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v8, "begin to download"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1695
    :cond_2
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v8, "initial sync not complete yet, GSO events until initial sync is finished"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1700
    .end local v6    # "initSynStatuc":I
    :goto_0
    move-wide v12, v4

    .end local v4    # "rowId":J
    .local v12, "rowId":J
    :goto_1
    move-object/from16 v14, p2

    :try_start_4
    iget-object v15, v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v9, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v5, 0x7

    move-object v4, v9

    move-wide v6, v12

    move v8, v3

    move-object v0, v9

    move-object v9, v10

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1704
    if-eqz v11, :cond_3

    const/4 v0, 0x0

    :try_start_5
    invoke-static {v0, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0

    .line 1706
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    :cond_3
    goto :goto_4

    .line 1665
    .end local v12    # "rowId":J
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object/from16 v14, p2

    :goto_2
    move-object v4, v0

    .end local v3    # "mIsGoforwardSync":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :try_start_6
    throw v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1704
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local v10    # "line":Ljava/lang/String;
    .restart local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :catchall_2
    move-exception v0

    move-object v5, v0

    if-eqz v11, :cond_4

    :try_start_7
    invoke-static {v4, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "mIsGoforwardSync":Z
    .end local v10    # "line":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .end local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :cond_4
    throw v5
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_0

    .end local v11    # "summaryCs":Landroid/database/Cursor;
    .restart local v3    # "mIsGoforwardSync":Z
    .restart local v10    # "line":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .restart local p2    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .restart local p3    # "notification":Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    move-object/from16 v14, p2

    .line 1705
    .local v0, "e":Ljava/lang/NullPointerException;
    :goto_3
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "null pointer exception: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1707
    .end local v0    # "e":Ljava/lang/NullPointerException;
    :goto_4
    return-void
.end method

.method private handleExistingBufferForDeviceIMDNUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    .locals 3
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;

    .line 1266
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleExistingBufferForDeviceIMDNUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", cs:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1268
    return-void
.end method

.method private handleNonExistingBufferForDeviceIMDNUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;

    .line 1271
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNonExistingBufferForDeviceIMDNUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1273
    return-void
.end method

.method private handleNotificationNmsEventUnavailableUsingCorrId(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;JZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 16
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "downloadlist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .param p3, "summaryrowId"    # J
    .param p5, "isGoforward"    # Z
    .param p6, "line"    # Ljava/lang/String;
    .param p7, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1938
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v9, p5

    move-object/from16 v10, p7

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "handleNotificationNmsEventUnavailableUsingCorrId()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1939
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isNmsEventHasMessageDetail()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1940
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->requiresInterworkingCrossSearch()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1941
    invoke-direct {v0, v1, v9, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->crossChangedObjectSearchLegacy(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;ZLcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)I

    move-result v11

    .line 1943
    .local v11, "contractTypeFromLegacy":I
    const/4 v3, 0x1

    if-eq v11, v3, :cond_0

    .line 1945
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    move-wide/from16 v12, p3

    invoke-virtual {v3, v12, v13, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->updateSummaryDbUsingMessageType(JI)J

    goto :goto_0

    .line 1947
    :cond_0
    move-wide/from16 v12, p3

    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataType:Ljava/lang/String;

    invoke-direct {v0, v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->isLongSmsPushNotification(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1948
    iget-object v14, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v4, 0x7

    move-object v3, v15

    move-wide/from16 v5, p3

    move/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1952
    :cond_1
    new-instance v3, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    iget v4, v10, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataContractType:I

    iget-object v5, v10, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataType:Ljava/lang/String;

    invoke-direct {v3, v1, v9, v4, v5}, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;-><init>(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;ZILjava/lang/String;)V

    .line 1954
    .local v3, "omaobject":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    invoke-direct {v0, v3, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->insertRcsMessageUseNmsEventwithMessageContent(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 1956
    .end local v3    # "omaobject":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local v11    # "contractTypeFromLegacy":I
    :goto_0
    goto :goto_1

    .line 1957
    :cond_2
    move-wide/from16 v12, p3

    new-instance v3, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    iget v4, v10, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataContractType:I

    iget-object v5, v10, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mDataType:Ljava/lang/String;

    invoke-direct {v3, v1, v9, v4, v5}, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;-><init>(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;ZILjava/lang/String;)V

    .line 1959
    .restart local v3    # "omaobject":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    invoke-direct {v0, v3, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->insertRcsMessageUseNmsEventwithMessageContent(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J

    .line 1960
    .end local v3    # "omaobject":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    goto :goto_1

    .line 1962
    :cond_3
    move-wide/from16 v12, p3

    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v4, 0x7

    move-object v3, v14

    move-wide/from16 v5, p3

    move/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1966
    :goto_1
    return-void
.end method

.method private handleObjectDownloadCrossSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)I
    .locals 3
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "line"    # Ljava/lang/String;
    .param p3, "isGoforward"    # Z

    .line 304
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleObjectDownloadCrossSearch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->requiresInterworkingCrossSearch()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 306
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->crossObjectSearchLegacy(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)I

    move-result v0

    .line 307
    .local v0, "contractTypeFromLegacy":I
    if-eq v0, v1, :cond_0

    .line 309
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 310
    return v0

    .line 313
    .end local v0    # "contractTypeFromLegacy":I
    :cond_0
    return v1
.end method

.method private handleObjectFtDownloadWithThmbEnabled(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 23
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 121
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "handleObjectFtDownloadWithThmbEnabled: "

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    const-wide/16 v3, -0x1

    .line 123
    .local v3, "bufferDbId":J
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v5}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v5, v0

    .line 124
    .local v5, "cs":Landroid/database/Cursor;
    :try_start_1
    iget-object v6, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 125
    .local v12, "line":Ljava/lang/String;
    if-eqz v5, :cond_2

    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 126
    const-string v6, "_bufferdbid"

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    int-to-long v3, v6

    .line 127
    const-string v6, "_id"

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 128
    .local v6, "_id":I
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleObjectFtDownloadWithThmbEnabled find bufferDB: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " bufferid: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " _id: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    const-string v7, "_bufferdbid=?"

    move-object v15, v7

    .line 131
    .local v15, "selectUpdate":Ljava/lang/String;
    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/String;

    const/4 v9, 0x0

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v9

    move-object v14, v8

    .line 132
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v8

    .line 133
    .local v13, "cv":Landroid/content/ContentValues;
    const-string/jumbo v8, "payloadurl"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadURL:Ljava/net/URL;

    invoke-virtual {v9}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    const-string v8, "content_type"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v13, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->handlePayloadParts([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v8

    move-object v11, v8

    .line 137
    .local v11, "payloadcv":Landroid/content/ContentValues;
    invoke-virtual {v13, v11}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 138
    const-string/jumbo v8, "thumbnail_path"

    invoke-virtual {v11, v8}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string/jumbo v9, "syncaction"

    const-string/jumbo v10, "syncdirection"

    if-eqz v8, :cond_0

    .line 139
    :try_start_2
    sget-object v8, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v0, "thumbnail exists, update message app"

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 142
    .local v0, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 143
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v9, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 144
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v8, 0x1

    invoke-virtual {v7, v8, v13, v15, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 146
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v7, v6, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    .line 147
    nop

    .line 148
    const/4 v7, 0x1

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v8

    .line 149
    invoke-virtual {v1, v7, v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v7

    .line 147
    invoke-virtual {v1, v8, v7, v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 151
    .end local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto/16 :goto_0

    :cond_0
    const-string/jumbo v0, "payloadpartFull"

    invoke-virtual {v11, v0}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v7, "no thumbnail exists, download full payload"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v0, v7, v8}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 155
    .restart local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 156
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v9, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 157
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v8, 0x1

    invoke-virtual {v7, v8, v13, v15, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 159
    new-instance v7, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    move-object v9, v7

    .line 160
    .local v9, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v10, v9, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v8, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v16, 0x1

    const/16 v17, 0x0

    move-object v7, v8

    move-object/from16 v19, v8

    move/from16 v8, v16

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    .end local v9    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .local v20, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    move-wide v9, v3

    move-object/from16 v22, v11

    .end local v11    # "payloadcv":Landroid/content/ContentValues;
    .local v22, "payloadcv":Landroid/content/ContentValues;
    move/from16 v11, v17

    invoke-direct/range {v7 .. v12}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    move-object/from16 v8, v19

    move-object/from16 v7, v21

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    move-object/from16 v8, v20

    .end local v20    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .local v8, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    invoke-interface {v7, v8}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 164
    .end local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v8    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    goto :goto_0

    .line 165
    .end local v22    # "payloadcv":Landroid/content/ContentValues;
    .restart local v11    # "payloadcv":Landroid/content/ContentValues;
    :cond_1
    move-object/from16 v22, v11

    .end local v11    # "payloadcv":Landroid/content/ContentValues;
    .restart local v22    # "payloadcv":Landroid/content/ContentValues;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v7, "no payload parts, download through payload URL"

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v0, v7, v8}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 168
    .restart local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 169
    iget-object v7, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v9, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 170
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v8, 0x1

    invoke-virtual {v7, v8, v13, v15, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 172
    new-instance v7, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v7}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 173
    .local v7, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v8, v7, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v9, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v10, 0x1

    const/16 v17, 0x0

    move-object v11, v13

    .end local v13    # "cv":Landroid/content/ContentValues;
    .local v11, "cv":Landroid/content/ContentValues;
    move-object v13, v9

    move-object/from16 v19, v14

    .end local v14    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v19, "selectionArgsUpdate":[Ljava/lang/String;
    move v14, v10

    move-object v10, v15

    .end local v15    # "selectUpdate":Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    move-wide v15, v3

    move-object/from16 v18, v12

    invoke-direct/range {v13 .. v18}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 176
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v8, v7}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 178
    .end local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v6    # "_id":I
    .end local v7    # "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v10    # "selectUpdate":Ljava/lang/String;
    .end local v11    # "cv":Landroid/content/ContentValues;
    .end local v19    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v22    # "payloadcv":Landroid/content/ContentValues;
    :goto_0
    goto :goto_1

    .line 179
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v6, "handleObjectFtDownloadWithThmbEnabled: RCS not found"

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 181
    .end local v12    # "line":Ljava/lang/String;
    :goto_1
    if-eqz v5, :cond_3

    const/4 v0, 0x0

    :try_start_3
    invoke-static {v0, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_1

    .line 184
    .end local v5    # "cs":Landroid/database/Cursor;
    :cond_3
    goto :goto_3

    .line 123
    .restart local v5    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-wide v6, v3

    move-object v3, v0

    .end local v3    # "bufferDbId":J
    .end local v5    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :try_start_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 181
    .restart local v5    # "cs":Landroid/database/Cursor;
    .local v6, "bufferDbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_1
    move-exception v0

    move-object v4, v0

    if-eqz v5, :cond_4

    :try_start_5
    invoke-static {v3, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v6    # "bufferDbId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :cond_4
    throw v4
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0

    .end local v5    # "cs":Landroid/database/Cursor;
    .restart local v6    # "bufferDbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catch_0
    move-exception v0

    move-wide v3, v6

    goto :goto_2

    .end local v6    # "bufferDbId":J
    .restart local v3    # "bufferDbId":J
    :catch_1
    move-exception v0

    .line 182
    .local v0, "e0":Ljava/lang/NullPointerException;
    :goto_2
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "nullpointer: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 185
    .end local v0    # "e0":Ljava/lang/NullPointerException;
    :goto_3
    return-wide v3
.end method

.method private insertRcsMessageUseNmsEventwithMessageContent(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J
    .locals 13
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "mIsGoforwardSync"    # Z

    .line 96
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "insertRcsMessageUseNmsEventwithMessageContent: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchOrCreateSession(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "chatId":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 100
    const-wide/16 v1, -0x1

    return-wide v1

    .line 102
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSMessageToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v1

    .line 104
    .local v1, "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-wide v9, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    .line 105
    .local v9, "rowId":J
    iget v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v4, 0xb

    if-ne v3, v4, :cond_1

    .line 106
    iget v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v3

    iget v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    .line 107
    invoke-virtual {p0, v4, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v2

    .line 106
    invoke-virtual {p0, v3, v2, v9, v10}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_0

    .line 108
    :cond_1
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v3, 0xc

    if-ne v2, v3, :cond_2

    .line 109
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v2}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 110
    .local v2, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v12, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v4, 0x1

    iget-object v8, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    move-object v3, v12

    move-wide v5, v9

    move v7, p2

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 114
    .end local v2    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    goto :goto_0

    .line 115
    :cond_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid mObjectType: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    :goto_0
    return-wide v9
.end method

.method private isLongSmsPushNotification(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Ljava/lang/String;)Z
    .locals 2
    .param p1, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p2, "dataType"    # Ljava/lang/String;

    .line 1969
    const-string v0, "CHAT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->content:[Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/RcsContent;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->extendedMessage:Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/TmoGcmMessage;->content:[Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/RcsContent;

    aget-object v0, v0, v1

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/RcsContent;->content:Ljava/lang/String;

    .line 1973
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1974
    const/4 v0, 0x1

    return v0

    .line 1976
    :cond_0
    return v1
.end method

.method private onDownloadRequestFromApp(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    .locals 24
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;

    .line 1149
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v3, "syncaction"

    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onDownloadRequestFromApp: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1150
    iget v4, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_7

    .line 1151
    iget-object v4, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v6, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    .line 1152
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    .line 1151
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingRowId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .local v4, "cs":Landroid/database/Cursor;
    const/4 v6, 0x0

    .line 1153
    if-eqz v4, :cond_5

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 1154
    const-string v7, "is_filetransfer"

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    const/4 v8, 0x0

    if-ne v7, v5, :cond_0

    .line 1155
    move v7, v5

    goto :goto_0

    :cond_0
    move v7, v8

    .line 1156
    .local v7, "isFt":Z
    :goto_0
    const-string v9, "file_path"

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 1157
    .local v9, "filepath":Ljava/lang/String;
    const-string v10, "file_name"

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1158
    .local v10, "filename":Ljava/lang/String;
    const-string v11, "_bufferdbid"

    .line 1159
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 1158
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 1160
    .local v11, "bufferDbId":J
    const/4 v13, 0x0

    .line 1161
    .local v13, "isExist":Z
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_2

    .line 1162
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1163
    .local v14, "file":Ljava/io/File;
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v15

    if-eqz v15, :cond_2

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_2

    .line 1164
    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v15

    const-wide/16 v17, 0x0

    cmp-long v15, v15, v17

    if-lez v15, :cond_1

    move v15, v5

    goto :goto_1

    :cond_1
    move v15, v8

    :goto_1
    move v13, v15

    move/from16 v19, v13

    goto :goto_2

    .line 1167
    .end local v14    # "file":Ljava/io/File;
    :cond_2
    move/from16 v19, v13

    .end local v13    # "isExist":Z
    .local v19, "isExist":Z
    :goto_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v13

    invoke-interface {v13}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v13

    if-eqz v13, :cond_3

    if-eqz v7, :cond_3

    if-eqz v19, :cond_3

    .line 1169
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "file already exist, notify message app directly: "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1170
    iget v0, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v0

    iget v3, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    .line 1171
    invoke-virtual {v1, v3, v5}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v3

    .line 1170
    invoke-virtual {v1, v0, v3, v11, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1197
    invoke-static {v6, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1172
    return-void

    .line 1174
    :cond_3
    nop

    .line 1175
    :try_start_1
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    .line 1174
    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v13

    move-object v15, v13

    .line 1176
    .local v15, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 1177
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    invoke-interface {v4, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    .line 1176
    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v13

    move-object v14, v13

    .line 1179
    .local v14, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v13, v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v13, v14}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    .line 1180
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "duplicate download request!"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1197
    invoke-static {v6, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1181
    return-void

    .line 1183
    :cond_4
    :try_start_2
    const-string v13, "_bufferdbid= ?"

    .line 1184
    .local v13, "selection":Ljava/lang/String;
    new-array v6, v5, [Ljava/lang/String;

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v16

    aput-object v16, v6, v8

    .line 1185
    .local v6, "selectionArgs":[Ljava/lang/String;
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 1186
    .local v8, "cv":Landroid/content/ContentValues;
    sget-object v16, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual/range {v16 .. v16}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v8, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1187
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1188
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v8, v13, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1190
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 1191
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-object/from16 v20, v6

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .local v20, "selectionArgs":[Ljava/lang/String;
    iget v6, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    const/16 v17, 0x0

    move/from16 v21, v7

    .end local v7    # "isFt":Z
    .local v21, "isFt":Z
    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mLine:Ljava/lang/String;

    move-object/from16 v22, v13

    .end local v13    # "selection":Ljava/lang/String;
    .local v22, "selection":Ljava/lang/String;
    move-object v13, v5

    move-object/from16 v23, v14

    .end local v14    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v23, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    move v14, v6

    move-object v6, v15

    .end local v15    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v6, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move-wide v15, v11

    move-object/from16 v18, v7

    invoke-direct/range {v13 .. v18}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1193
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v3, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1194
    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v6    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v8    # "cv":Landroid/content/ContentValues;
    .end local v9    # "filepath":Ljava/lang/String;
    .end local v10    # "filename":Ljava/lang/String;
    .end local v11    # "bufferDbId":J
    .end local v19    # "isExist":Z
    .end local v20    # "selectionArgs":[Ljava/lang/String;
    .end local v21    # "isFt":Z
    .end local v22    # "selection":Ljava/lang/String;
    .end local v23    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    goto :goto_3

    .line 1195
    :cond_5
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v3, "onDownloadRequestFromApp: id not found"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1197
    :goto_3
    if-eqz v4, :cond_7

    const/4 v0, 0x0

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_4

    .line 1151
    :catchall_0
    move-exception v0

    move-object v3, v0

    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    :try_start_3
    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1197
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    :catchall_1
    move-exception v0

    move-object v5, v0

    if-eqz v4, :cond_6

    invoke-static {v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v5

    .line 1199
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_7
    :goto_4
    return-void
.end method

.method private onNewPartcptsInserted(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    .line 1292
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNewParticipantInserted: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1293
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1294
    .local v0, "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1295
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertToRCSParticipantsBufferDB(Landroid/database/Cursor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1293
    :catchall_0
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1297
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1298
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_1
    return-void
.end method

.method private onNewSessionInserted(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    .line 1317
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNewSessionInserted: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1318
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mChatId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->querySessionUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1319
    .local v0, "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1320
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertSingleSessionToRcsBuffer(Landroid/database/Cursor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1318
    :catchall_0
    move-exception v1

    .end local v0    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1322
    .restart local v0    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1323
    .end local v0    # "cs":Landroid/database/Cursor;
    :cond_1
    return-void
.end method

.method private onNmsEventChangedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;)V
    .locals 5
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    .line 2074
    nop

    .line 2075
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 2074
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 2076
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventChangedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2077
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    .line 2078
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 2079
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2078
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2080
    .local v3, "sms":Landroid/database/Cursor;
    if-eqz v3, :cond_0

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2081
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v4, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventChangedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2078
    :catchall_0
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "sms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2084
    .restart local v0    # "type":I
    .restart local v3    # "sms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_1
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    .line 2085
    .end local v3    # "sms":Landroid/database/Cursor;
    :cond_1
    const/4 v3, 0x4

    if-ne v0, v3, :cond_3

    .line 2086
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 2087
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2086
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2088
    .local v3, "mmscs":Landroid/database/Cursor;
    if-eqz v3, :cond_2

    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2089
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v4, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventChangedObjBufferDbMmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2086
    :catchall_2
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "mmscs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2092
    .restart local v0    # "type":I
    .restart local v3    # "mmscs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_3
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_2
    :goto_1
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    .line 2094
    .end local v3    # "mmscs":Landroid/database/Cursor;
    :cond_3
    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2095
    .local v3, "rcsCs":Landroid/database/Cursor;
    if-eqz v3, :cond_4

    :try_start_4
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 2096
    invoke-virtual {p0, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventChangedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 2094
    :catchall_4
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "rcsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 2098
    .restart local v0    # "type":I
    .restart local v3    # "rcsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    :catchall_5
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_4
    :goto_2
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2100
    .end local v3    # "rcsCs":Landroid/database/Cursor;
    :cond_5
    :goto_3
    return-void
.end method

.method private onNmsEventDeletedObjSummaryDbAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V
    .locals 5
    .param p1, "summaryCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    .line 2104
    nop

    .line 2105
    const-string v0, "messagetype"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 2104
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 2106
    .local v0, "type":I
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNmsEventDeletedObjSummaryDbAvailableUsingUrl(), type: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2107
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1

    .line 2108
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 2109
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2108
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->querySMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2110
    .local v3, "sms":Landroid/database/Cursor;
    if-eqz v3, :cond_0

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2111
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;

    invoke-virtual {v4, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/SmsScheduler;->onNmsEventDeletedObjBufferDbSmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2108
    :catchall_0
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "sms":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2114
    .restart local v0    # "type":I
    .restart local v3    # "sms":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_1
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    .line 2115
    .end local v3    # "sms":Landroid/database/Cursor;
    :cond_1
    const/4 v3, 0x4

    if-ne v0, v3, :cond_3

    .line 2116
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    iget-object v4, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    .line 2117
    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2116
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->queryMMSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2118
    .local v3, "mmscs":Landroid/database/Cursor;
    if-eqz v3, :cond_2

    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2119
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMmsScheduler:Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;

    invoke-virtual {v4, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/MmsScheduler;->onNmsEventDeletedObjBufferDbMmsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 2116
    :catchall_2
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "mmscs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 2122
    .restart local v0    # "type":I
    .restart local v3    # "mmscs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_3
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_2
    :goto_1
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    .line 2124
    .end local v3    # "mmscs":Landroid/database/Cursor;
    :cond_3
    iget-object v3, p2, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2125
    .local v3, "rcscs":Landroid/database/Cursor;
    if-eqz v3, :cond_4

    :try_start_4
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 2126
    invoke-virtual {p0, v3, p2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNmsEventDeletedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    .line 2124
    :catchall_4
    move-exception v1

    .end local v0    # "type":I
    .end local v3    # "rcscs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "summaryCs":Landroid/database/Cursor;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 2128
    .restart local v0    # "type":I
    .restart local v3    # "rcscs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "summaryCs":Landroid/database/Cursor;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    :catchall_5
    move-exception v2

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_4
    :goto_2
    if-eqz v3, :cond_5

    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2131
    .end local v3    # "rcscs":Landroid/database/Cursor;
    :cond_5
    :goto_3
    return-void
.end method

.method private onUpdateFromDeviceIMFT(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 5
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    .param p2, "mIsGoforwardSync"    # Z
    .param p3, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 1203
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceIMFT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1204
    const/4 v0, 0x0

    .line 1205
    .local v0, "cs":Landroid/database/Cursor;
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_7

    .line 1207
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag:[I

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1231
    :pswitch_0
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingRowId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1232
    goto :goto_0

    .line 1228
    :pswitch_1
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "onUpdateFromDeviceIMFT no such actions for rcs"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1245
    if-eqz v0, :cond_0

    .line 1246
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 1229
    :cond_0
    return-void

    .line 1218
    :pswitch_2
    :try_start_1
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mChatId:Ljava/lang/String;

    if-nez v1, :cond_1

    .line 1219
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    .line 1220
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    .line 1219
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingRowId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    goto :goto_0

    .line 1222
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mChatId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1224
    goto :goto_0

    .line 1215
    :pswitch_3
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingRowId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1216
    goto :goto_0

    .line 1212
    :pswitch_4
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mImdnId:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mLine:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1213
    goto :goto_0

    .line 1209
    :pswitch_5
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mImdnId:Ljava/lang/String;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mLine:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1210
    nop

    .line 1236
    :goto_0
    if-eqz v0, :cond_3

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1238
    :cond_2
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleExistingBufferForDeviceRCSUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1240
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 1241
    :cond_3
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    .line 1242
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleNonExistingBufferForDeviceRCSUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1245
    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    .line 1246
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_5
    goto :goto_3

    .line 1245
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_6

    .line 1246
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_6
    throw v1

    .line 1249
    :cond_7
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    const/16 v2, 0xd

    if-ne v1, v2, :cond_a

    .line 1251
    :try_start_2
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mImdnId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchBufferNotificationUsingImdn(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    move-object v0, v1

    .line 1252
    if-eqz v0, :cond_8

    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1253
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleExistingBufferForDeviceIMDNUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V

    goto :goto_2

    .line 1255
    :cond_8
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleNonExistingBufferForDeviceIMDNUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1258
    :goto_2
    if-eqz v0, :cond_a

    .line 1259
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_3

    .line 1258
    :catchall_1
    move-exception v1

    if-eqz v0, :cond_9

    .line 1259
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_9
    throw v1

    .line 1263
    :cond_a
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private registerRcsDbSessionObserver(Landroid/os/Looper;)V
    .locals 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 2181
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mRcsDbSessionObserver:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

    if-eqz v0, :cond_0

    .line 2182
    return-void

    .line 2184
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

    invoke-direct {v0, p0, p0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;-><init>(Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mRcsDbSessionObserver:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

    .line 2185
    const-string v0, "content://com.samsung.rcs.cmstore/chat/"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2186
    .local v0, "sessionUpdateUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mRcsDbSessionObserver:Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$RcsDbSessionObserver;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 2188
    return-void
.end method


# virtual methods
.method public cleanAllBufferDB()V
    .locals 1

    .line 1580
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->cleanAllBufferDB()V

    .line 1581
    return-void
.end method

.method public deleteRCSBufferDBwithResUrl(Ljava/lang/String;)I
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 1433
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteRCSBufferDBwithResUrl(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public handleCloudNotifyGSOChangedObj(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Lcom/sec/internal/omanetapi/nms/data/Object;)V
    .locals 34
    .param p1, "pobjt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 1711
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleCloudNotifyGSOChangedObj(), objt is: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1712
    const/4 v0, 0x0

    .line 1713
    .local v0, "subject":Ljava/lang/String;
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    iget-object v3, v3, Lcom/sec/internal/omanetapi/nms/data/AttributeList;->attribute:[Lcom/sec/internal/omanetapi/nms/data/Attribute;

    array-length v4, v3

    const/4 v5, 0x0

    move-object v6, v0

    move v0, v5

    .end local v0    # "subject":Ljava/lang/String;
    .local v6, "subject":Ljava/lang/String;
    :goto_0
    if-ge v0, v4, :cond_17

    aget-object v7, v3, v0

    .line 1714
    .local v7, "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    array-length v9, v8

    move v10, v5

    :goto_1
    if-ge v10, v9, :cond_0

    aget-object v11, v8, v10

    .line 1715
    .local v11, "value":Ljava/lang/String;
    sget-object v12, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Attribute key: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ", value: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1714
    .end local v11    # "value":Ljava/lang/String;
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 1717
    :cond_0
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    const-string/jumbo v9, "subject"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 1718
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    aget-object v6, v8, v5

    .line 1720
    :cond_1
    sget-object v8, Lcom/sec/internal/omanetapi/nms/data/AttributeNames;->textcontent:Ljava/lang/String;

    iget-object v10, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->name:Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_16

    .line 1722
    iget-object v8, v7, Lcom/sec/internal/omanetapi/nms/data/Attribute;->value:[Ljava/lang/String;

    array-length v10, v8

    move v11, v5

    :goto_2
    if-ge v11, v10, :cond_15

    aget-object v12, v8, v11

    .line 1723
    .local v12, "value":Ljava/lang/String;
    invoke-static {v12}, Lcom/sec/internal/omanetapi/nms/XmlParser;->parseGroupState(Ljava/lang/String;)Lcom/sec/internal/omanetapi/nms/data/GroupState;

    move-result-object v13

    .line 1724
    .local v13, "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    if-eqz v13, :cond_2

    .line 1725
    sget-object v14, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GroupState after xmlParser: "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Lcom/sec/internal/omanetapi/nms/data/GroupState;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v14, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 1727
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v14, "GroupState after xmlParser is null."

    invoke-static {v5, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1729
    :goto_3
    iput-object v6, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->subject:Ljava/lang/String;

    .line 1731
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 1732
    .local v5, "cv":Landroid/content/ContentValues;
    iget-object v14, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->group_type:Ljava/lang/String;

    const-string/jumbo v15, "open"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v14

    const-string v15, "chat_type"

    if-eqz v14, :cond_3

    .line 1733
    sget-object v14, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "group type: open"

    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1734
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v15, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_4

    .line 1736
    :cond_3
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v5, v15, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1738
    :goto_4
    iget-object v2, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->subject:Ljava/lang/String;

    invoke-virtual {v5, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1739
    iget-object v2, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->lastfocussessionid:Ljava/lang/String;

    const-string/jumbo v14, "session_uri"

    invoke-virtual {v5, v14, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1740
    const/4 v2, 0x0

    .line 1743
    .local v2, "chatId":Ljava/lang/String;
    iget-object v15, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v15}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryAllSession()Landroid/database/Cursor;

    move-result-object v15

    .line 1744
    .local v15, "sc":Landroid/database/Cursor;
    move-object/from16 v17, v2

    .end local v2    # "chatId":Ljava/lang/String;
    .local v17, "chatId":Ljava/lang/String;
    if-nez v15, :cond_5

    .line 1745
    :try_start_0
    sget-object v14, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "queryAllSession, cursor is null"

    invoke-static {v14, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1767
    if-eqz v15, :cond_4

    const/4 v2, 0x0

    invoke-static {v2, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_4
    move/from16 v31, v0

    move-object/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-object/from16 v25, v9

    move/from16 v26, v10

    goto/16 :goto_10

    .line 1743
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v24, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v28, v12

    goto/16 :goto_11

    .line 1748
    :cond_5
    const/4 v2, -0x1

    .line 1749
    .local v2, "index":I
    move/from16 v18, v2

    .end local v2    # "index":I
    .local v18, "index":I
    :try_start_1
    iget-object v2, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->lastfocussessionid:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    if-eqz v2, :cond_6

    .line 1750
    :try_start_2
    iget-object v2, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->lastfocussessionid:Ljava/lang/String;

    move-object/from16 v19, v3

    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v18    # "index":I
    .restart local v2    # "index":I
    goto :goto_5

    .line 1749
    .end local v2    # "index":I
    .restart local v18    # "index":I
    :cond_6
    move-object/from16 v19, v3

    move/from16 v2, v18

    .line 1752
    .end local v18    # "index":I
    .restart local v2    # "index":I
    :goto_5
    const/4 v3, 0x0

    .line 1753
    .local v3, "subString":Ljava/lang/String;
    if-lez v2, :cond_12

    .line 1754
    move-object/from16 v18, v3

    .end local v3    # "subString":Ljava/lang/String;
    .local v18, "subString":Ljava/lang/String;
    :try_start_3
    iget-object v3, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->lastfocussessionid:Ljava/lang/String;

    move/from16 v20, v4

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 1758
    .end local v18    # "subString":Ljava/lang/String;
    .restart local v3    # "subString":Ljava/lang/String;
    :goto_6
    invoke-interface {v15}, Landroid/database/Cursor;->moveToNext()Z

    move-result v16
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    const-string v4, "chat_id"

    if-eqz v16, :cond_8

    .line 1759
    move/from16 v16, v2

    .end local v2    # "index":I
    .local v16, "index":I
    :try_start_4
    invoke-interface {v15, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1760
    .local v2, "suri":Ljava/lang/String;
    move-object/from16 v21, v6

    .end local v6    # "subject":Ljava/lang/String;
    .local v21, "subject":Ljava/lang/String;
    :try_start_5
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object/from16 v22, v7

    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .local v22, "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :try_start_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v23, v8

    const-string/jumbo v8, "session uri: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1761
    if-eqz v2, :cond_7

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 1762
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v15, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1763
    .end local v17    # "chatId":Ljava/lang/String;
    .local v6, "chatId":Ljava/lang/String;
    :try_start_7
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "chat id: "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 1764
    goto :goto_7

    .line 1743
    .end local v2    # "suri":Ljava/lang/String;
    .end local v3    # "subString":Ljava/lang/String;
    .end local v16    # "index":I
    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object/from16 v24, v5

    move-object/from16 v17, v6

    move-object/from16 v28, v12

    goto/16 :goto_11

    .line 1766
    .end local v6    # "chatId":Ljava/lang/String;
    .restart local v3    # "subString":Ljava/lang/String;
    .restart local v16    # "index":I
    .restart local v17    # "chatId":Ljava/lang/String;
    :cond_7
    move/from16 v2, v16

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    const/4 v4, 0x0

    goto :goto_6

    .line 1743
    .end local v3    # "subString":Ljava/lang/String;
    .end local v16    # "index":I
    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object/from16 v24, v5

    move-object/from16 v28, v12

    goto/16 :goto_11

    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :catchall_3
    move-exception v0

    move-object/from16 v22, v7

    move-object v1, v0

    move-object/from16 v24, v5

    move-object/from16 v28, v12

    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    goto/16 :goto_11

    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .local v6, "subject":Ljava/lang/String;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :catchall_4
    move-exception v0

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object v1, v0

    move-object/from16 v24, v5

    move-object/from16 v28, v12

    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    goto/16 :goto_11

    .line 1758
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .local v2, "index":I
    .restart local v3    # "subString":Ljava/lang/String;
    .restart local v6    # "subject":Ljava/lang/String;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :cond_8
    move/from16 v16, v2

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    .line 1767
    .end local v2    # "index":I
    .end local v3    # "subString":Ljava/lang/String;
    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    move-object/from16 v6, v17

    .end local v17    # "chatId":Ljava/lang/String;
    .local v6, "chatId":Ljava/lang/String;
    :goto_7
    const/4 v2, 0x0

    invoke-static {v2, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1768
    .end local v15    # "sc":Landroid/database/Cursor;
    if-eqz v6, :cond_11

    .line 1770
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v2, v6, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateSessionBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I

    .line 1771
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v2, v6, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSSessionDb(Ljava/lang/String;Landroid/content/ContentValues;)I

    .line 1772
    invoke-virtual {v5, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1773
    const/16 v2, 0xa

    invoke-virtual {v1, v5, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppFetchBuffer(Landroid/content/ContentValues;I)V

    .line 1779
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1780
    .local v2, "cs":Landroid/database/Cursor;
    :goto_8
    const-string/jumbo v3, "uri"

    const-string v7, "alias"

    const-string v8, "Administrator"

    const-string/jumbo v14, "type"

    if-eqz v2, :cond_e

    :try_start_8
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_e

    .line 1781
    new-instance v15, Lcom/sec/internal/omanetapi/nms/data/Part;

    invoke-direct {v15}, Lcom/sec/internal/omanetapi/nms/data/Part;-><init>()V

    .line 1782
    .local v15, "par":Lcom/sec/internal/omanetapi/nms/data/Part;
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->name:Ljava/lang/String;

    .line 1783
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    .line 1784
    invoke-interface {v2, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    .line 1785
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    move-object/from16 v24, v5

    .end local v5    # "cv":Landroid/content/ContentValues;
    .local v24, "cv":Landroid/content/ContentValues;
    :try_start_9
    const-string v5, "Participant: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Lcom/sec/internal/omanetapi/nms/data/Part;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1786
    iget-object v3, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1787
    .local v3, "telLine":Ljava/lang/String;
    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1788
    .local v5, "line":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    move-object/from16 v25, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v26, v10

    const-string v10, "Participant name = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->name:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", telLine = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ", line = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    const/4 v7, 0x0

    .line 1790
    .local v7, "isExist":Z
    const-wide/16 v9, 0x0

    .line 1791
    .local v9, "_id":J
    const/16 v16, 0x0

    .line 1792
    .local v16, "tempPart":Lcom/sec/internal/omanetapi/nms/data/Part;
    move-object/from16 v17, v3

    .end local v3    # "telLine":Ljava/lang/String;
    .local v17, "telLine":Ljava/lang/String;
    iget-object v3, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->participantList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v18
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move/from16 v27, v7

    .end local v7    # "isExist":Z
    .local v27, "isExist":Z
    const-string v7, "_id"

    if-eqz v18, :cond_a

    :try_start_a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Lcom/sec/internal/omanetapi/nms/data/Part;

    move-object/from16 v28, v18

    .line 1793
    .local v28, "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    move-object/from16 v18, v3

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    move-wide/from16 v29, v9

    .end local v9    # "_id":J
    .local v29, "_id":J
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "participant comm_addr = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    move-object/from16 v10, v28

    move-object/from16 v28, v12

    .end local v12    # "value":Ljava/lang/String;
    .local v10, "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    .local v28, "value":Ljava/lang/String;
    :try_start_b
    iget-object v12, v10, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1794
    iget-object v3, v10, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1795
    .local v3, "telUri":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v31, v0

    const-string/jumbo v0, "participant telUri = "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1796
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1797
    const/4 v0, 0x1

    .line 1798
    .end local v27    # "isExist":Z
    .local v0, "isExist":Z
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v32

    move-wide/from16 v29, v32

    .line 1799
    move-object/from16 v16, v10

    .line 1800
    iget-object v9, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->participantList:Ljava/util/ArrayList;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1801
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v18, v0

    .end local v0    # "isExist":Z
    .local v18, "isExist":Z
    const-string v0, "Remove Participant "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v10, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1802
    move-object/from16 v0, v16

    move/from16 v27, v18

    move-wide/from16 v9, v29

    goto :goto_a

    .line 1804
    .end local v3    # "telUri":Ljava/lang/String;
    .end local v10    # "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    .end local v18    # "isExist":Z
    .restart local v27    # "isExist":Z
    :cond_9
    move-object/from16 v3, v18

    move/from16 v7, v27

    move-object/from16 v12, v28

    move-wide/from16 v9, v29

    move/from16 v0, v31

    goto/16 :goto_9

    .line 1792
    .end local v28    # "value":Ljava/lang/String;
    .end local v29    # "_id":J
    .restart local v9    # "_id":J
    .restart local v12    # "value":Ljava/lang/String;
    :cond_a
    move/from16 v31, v0

    move-wide/from16 v29, v9

    move-object/from16 v28, v12

    .end local v9    # "_id":J
    .end local v12    # "value":Ljava/lang/String;
    .restart local v28    # "value":Ljava/lang/String;
    .restart local v29    # "_id":J
    move-object/from16 v0, v16

    .line 1805
    .end local v16    # "tempPart":Lcom/sec/internal/omanetapi/nms/data/Part;
    .end local v29    # "_id":J
    .local v0, "tempPart":Lcom/sec/internal/omanetapi/nms/data/Part;
    .restart local v9    # "_id":J
    :goto_a
    if-nez v27, :cond_b

    .line 1807
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 1808
    .end local v9    # "_id":J
    .local v7, "_id":J
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v3, v7, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteParticipantsUsingRowId(J)I

    .line 1809
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Delete RCS participant : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1811
    iget-object v3, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v9, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-virtual {v3, v9, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteParticipantsFromBufferDb(Ljava/lang/String;Ljava/lang/String;)I

    .line 1812
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Delete BufferDB participant : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c

    .line 1815
    .end local v7    # "_id":J
    .restart local v9    # "_id":J
    :cond_b
    if-eqz v0, :cond_d

    .line 1816
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Update participant : "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/omanetapi/nms/data/Part;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1817
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 1818
    .local v3, "updateCv":Landroid/content/ContentValues;
    iget-object v7, v0, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    if-eqz v7, :cond_c

    iget-object v7, v0, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    iget-object v7, v0, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    sget-object v8, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 1819
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v14, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_b

    .line 1821
    :cond_c
    sget-object v7, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v14, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1824
    :goto_b
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v7, v9, v10, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSParticipantsDb(JLandroid/content/ContentValues;)I

    .line 1826
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v8, "updateParticipantsBufferDb."

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1827
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v8, v15, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-virtual {v7, v8, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateParticipantsBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_c

    .line 1779
    .end local v0    # "tempPart":Lcom/sec/internal/omanetapi/nms/data/Part;
    .end local v3    # "updateCv":Landroid/content/ContentValues;
    .end local v5    # "line":Ljava/lang/String;
    .end local v9    # "_id":J
    .end local v15    # "par":Lcom/sec/internal/omanetapi/nms/data/Part;
    .end local v17    # "telLine":Ljava/lang/String;
    .end local v27    # "isExist":Z
    :catchall_5
    move-exception v0

    move-object v3, v0

    goto :goto_d

    .line 1830
    :cond_d
    :goto_c
    move-object/from16 v5, v24

    move-object/from16 v9, v25

    move/from16 v10, v26

    move-object/from16 v12, v28

    move/from16 v0, v31

    goto/16 :goto_8

    .line 1779
    .end local v28    # "value":Ljava/lang/String;
    .restart local v12    # "value":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object/from16 v28, v12

    move-object v3, v0

    .end local v12    # "value":Ljava/lang/String;
    .restart local v28    # "value":Ljava/lang/String;
    goto :goto_d

    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    .local v5, "cv":Landroid/content/ContentValues;
    .restart local v12    # "value":Ljava/lang/String;
    :catchall_7
    move-exception v0

    move-object/from16 v24, v5

    move-object/from16 v28, v12

    move-object v3, v0

    .end local v2    # "cs":Landroid/database/Cursor;
    .end local v5    # "cv":Landroid/content/ContentValues;
    .end local v6    # "chatId":Ljava/lang/String;
    .end local v12    # "value":Ljava/lang/String;
    .end local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "pobjt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    :goto_d
    :try_start_c
    throw v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 1831
    .restart local v2    # "cs":Landroid/database/Cursor;
    .restart local v6    # "chatId":Ljava/lang/String;
    .restart local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v24    # "cv":Landroid/content/ContentValues;
    .restart local v28    # "value":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "pobjt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    :catchall_8
    move-exception v0

    move-object v4, v0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    .line 1780
    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    .restart local v5    # "cv":Landroid/content/ContentValues;
    .restart local v12    # "value":Ljava/lang/String;
    :cond_e
    move/from16 v31, v0

    move-object/from16 v24, v5

    move-object/from16 v25, v9

    move/from16 v26, v10

    move-object/from16 v28, v12

    .line 1831
    .end local v5    # "cv":Landroid/content/ContentValues;
    .end local v12    # "value":Ljava/lang/String;
    .restart local v24    # "cv":Landroid/content/ContentValues;
    .restart local v28    # "value":Ljava/lang/String;
    if-eqz v2, :cond_f

    const/4 v0, 0x0

    invoke-static {v0, v2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1832
    .end local v2    # "cs":Landroid/database/Cursor;
    :cond_f
    iget-object v0, v13, Lcom/sec/internal/omanetapi/nms/data/GroupState;->participantList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/omanetapi/nms/data/Part;

    .line 1834
    .local v2, "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Insert participant : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/omanetapi/nms/data/Part;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1835
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 1836
    .local v5, "addCv":Landroid/content/ContentValues;
    iget-object v9, v2, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    const-string/jumbo v10, "status"

    if-eqz v9, :cond_10

    iget-object v9, v2, Lcom/sec/internal/omanetapi/nms/data/Part;->role:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 1837
    sget-object v9, Lcom/sec/internal/ims/im/ImParticipant$Type;->CHAIRMAN:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v14, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1838
    sget-object v9, Lcom/sec/internal/ims/im/ImParticipant$Status;->INITIAL:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_f

    .line 1840
    :cond_10
    sget-object v9, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v14, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1841
    sget-object v9, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v5, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1843
    :goto_f
    iget-object v9, v2, Lcom/sec/internal/omanetapi/nms/data/Part;->name:Ljava/lang/String;

    invoke-virtual {v5, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1844
    invoke-virtual {v5, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1845
    iget-object v9, v2, Lcom/sec/internal/omanetapi/nms/data/Part;->comm_addr:Ljava/lang/String;

    invoke-static {v9}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1846
    .local v9, "tline":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "tel Uri= "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1847
    invoke-virtual {v5, v3, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1848
    iget-object v10, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v10, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSParticipantsDb(Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 1850
    iget-object v10, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    move-object v15, v0

    const/4 v12, 0x2

    invoke-virtual {v10, v12, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v0

    .line 1851
    .local v0, "row":J
    sget-object v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    .end local v2    # "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    .local v16, "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    const-string v2, "add bufferDB RCS_PARTICIPANT, rowId="

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1852
    .end local v0    # "row":J
    .end local v5    # "addCv":Landroid/content/ContentValues;
    .end local v9    # "tline":Ljava/lang/String;
    .end local v16    # "participant":Lcom/sec/internal/omanetapi/nms/data/Part;
    move-object/from16 v1, p0

    move-object v0, v15

    goto/16 :goto_e

    .line 1775
    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    .local v5, "cv":Landroid/content/ContentValues;
    .restart local v12    # "value":Ljava/lang/String;
    :cond_11
    move/from16 v31, v0

    move-object/from16 v24, v5

    move-object/from16 v25, v9

    move/from16 v26, v10

    move-object/from16 v28, v12

    .end local v5    # "cv":Landroid/content/ContentValues;
    .end local v12    # "value":Ljava/lang/String;
    .restart local v24    # "cv":Landroid/content/ContentValues;
    .restart local v28    # "value":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "chatId is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1776
    goto :goto_10

    .line 1767
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    .local v2, "index":I
    .local v3, "subString":Ljava/lang/String;
    .restart local v5    # "cv":Landroid/content/ContentValues;
    .local v6, "subject":Ljava/lang/String;
    .local v7, "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v12    # "value":Ljava/lang/String;
    .local v15, "sc":Landroid/database/Cursor;
    .local v17, "chatId":Ljava/lang/String;
    :cond_12
    move/from16 v31, v0

    move/from16 v16, v2

    move-object/from16 v18, v3

    move/from16 v20, v4

    move-object/from16 v24, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-object/from16 v25, v9

    move/from16 v26, v10

    move-object/from16 v28, v12

    .end local v2    # "index":I
    .end local v3    # "subString":Ljava/lang/String;
    .end local v5    # "cv":Landroid/content/ContentValues;
    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .end local v12    # "value":Ljava/lang/String;
    .local v16, "index":I
    .local v18, "subString":Ljava/lang/String;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v24    # "cv":Landroid/content/ContentValues;
    .restart local v28    # "value":Ljava/lang/String;
    const/4 v0, 0x0

    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1722
    .end local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .end local v15    # "sc":Landroid/database/Cursor;
    .end local v16    # "index":I
    .end local v17    # "chatId":Ljava/lang/String;
    .end local v18    # "subString":Ljava/lang/String;
    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    :cond_13
    :goto_10
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move/from16 v4, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v9, v25

    move/from16 v10, v26

    move/from16 v0, v31

    const/4 v5, 0x0

    goto/16 :goto_2

    .line 1743
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v5    # "cv":Landroid/content/ContentValues;
    .restart local v6    # "subject":Ljava/lang/String;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v12    # "value":Ljava/lang/String;
    .restart local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .restart local v15    # "sc":Landroid/database/Cursor;
    .restart local v17    # "chatId":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object/from16 v24, v5

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v28, v12

    move-object v1, v0

    .end local v5    # "cv":Landroid/content/ContentValues;
    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .end local v12    # "value":Ljava/lang/String;
    .end local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .end local v15    # "sc":Landroid/database/Cursor;
    .end local v17    # "chatId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "pobjt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    :goto_11
    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    .line 1767
    .restart local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .restart local v15    # "sc":Landroid/database/Cursor;
    .restart local v17    # "chatId":Ljava/lang/String;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v24    # "cv":Landroid/content/ContentValues;
    .restart local v28    # "value":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "pobjt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "objt":Lcom/sec/internal/omanetapi/nms/data/Object;
    :catchall_a
    move-exception v0

    move-object v2, v0

    if-eqz v15, :cond_14

    invoke-static {v1, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_14
    throw v2

    .line 1722
    .end local v13    # "gs":Lcom/sec/internal/omanetapi/nms/data/GroupState;
    .end local v15    # "sc":Landroid/database/Cursor;
    .end local v17    # "chatId":Ljava/lang/String;
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .end local v24    # "cv":Landroid/content/ContentValues;
    .end local v28    # "value":Ljava/lang/String;
    .restart local v6    # "subject":Ljava/lang/String;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :cond_15
    move/from16 v31, v0

    move-object/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v21    # "subject":Ljava/lang/String;
    .restart local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    goto :goto_12

    .line 1720
    .end local v21    # "subject":Ljava/lang/String;
    .end local v22    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v6    # "subject":Ljava/lang/String;
    .restart local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    :cond_16
    move/from16 v31, v0

    move-object/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    .line 1713
    .end local v6    # "subject":Ljava/lang/String;
    .end local v7    # "att":Lcom/sec/internal/omanetapi/nms/data/Attribute;
    .restart local v21    # "subject":Ljava/lang/String;
    :goto_12
    add-int/lit8 v0, v31, 0x1

    const/4 v5, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move/from16 v4, v20

    move-object/from16 v6, v21

    goto/16 :goto_0

    .line 1856
    .end local v21    # "subject":Ljava/lang/String;
    .restart local v6    # "subject":Ljava/lang/String;
    :cond_17
    return-void
.end method

.method public handleDownLoadMessageResponse(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 4
    .param p1, "paramOMAObj"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "isSuccess"    # Z

    .line 1142
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleDownLoadMessageResponse: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1143
    if-nez p2, :cond_0

    sget-object v0, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->OBJECT_NOT_FOUND:Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getActionType()Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB$ActionType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1144
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->setMsgDeleted(IJ)V

    .line 1146
    :cond_0
    return-void
.end method

.method public handleExistingBufferForDeviceRCSUpdate(Landroid/database/Cursor;Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 22
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    .param p3, "mIsGoforwardSync"    # Z
    .param p4, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 759
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleExistingBufferForDeviceRCSUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 760
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v0

    .line 761
    .local v13, "cv":Landroid/content/ContentValues;
    nop

    .line 762
    const-string/jumbo v0, "syncaction"

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v11, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 761
    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v14

    .line 763
    .local v14, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 764
    const-string/jumbo v1, "syncdirection"

    invoke-interface {v11, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 763
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v15

    .line 765
    .local v15, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "linenum"

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v16

    .line 766
    .local v16, "line":Ljava/lang/String;
    const-string v2, "_bufferdbid"

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v11, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    .line 767
    .local v17, "bufferDbId":J
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    iget-object v8, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    move-wide/from16 v4, v17

    move-object v6, v15

    move-object v7, v14

    invoke-virtual/range {v2 .. v8}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v9

    .line 769
    .local v9, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v2, v9, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 770
    iget-object v1, v9, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v13, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 771
    iget-wide v0, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "_id"

    invoke-virtual {v13, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 772
    const-string v0, "is_filetransfer"

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v11, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    .line 773
    :cond_0
    move v0, v1

    :goto_0
    move v8, v0

    .line 774
    .local v8, "isFt":Z
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isFt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " , action: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    const-string/jumbo v0, "thumbnail_path"

    if-eqz v8, :cond_2

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iget-object v4, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 776
    const-string v3, "file_path"

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v11, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 777
    .local v3, "filepath":Ljava/lang/String;
    invoke-interface {v11, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v11, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 778
    .local v4, "thumbpath":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "filepath: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " , thumbpath: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 780
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 781
    .local v5, "file":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 782
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v7, "delete filepath."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 786
    .end local v5    # "file":Ljava/io/File;
    :cond_1
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 787
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 788
    .local v5, "thumbfile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 789
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v7, "delete thumbnail path."

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 794
    .end local v3    # "filepath":Ljava/lang/String;
    .end local v4    # "thumbpath":Ljava/lang/String;
    .end local v5    # "thumbfile":Ljava/io/File;
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v3

    invoke-interface {v3}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Received:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    iget-object v4, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    .line 795
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    if-eqz v8, :cond_4

    .line 797
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v4, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryIMFTUsingRowId(J)Landroid/database/Cursor;

    move-result-object v3

    .local v3, "rcsCs":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 798
    if-eqz v3, :cond_3

    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 799
    nop

    .line 800
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 799
    invoke-virtual {v13, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 797
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v3    # "rcsCs":Landroid/database/Cursor;
    .end local v8    # "isFt":Z
    .end local v9    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v14    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v15    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v16    # "line":Ljava/lang/String;
    .end local v17    # "bufferDbId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "cs":Landroid/database/Cursor;
    .end local p2    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    .end local p3    # "mIsGoforwardSync":Z
    .end local p4    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 802
    .restart local v3    # "rcsCs":Landroid/database/Cursor;
    .restart local v8    # "isFt":Z
    .restart local v9    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v14    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v15    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .restart local v16    # "line":Ljava/lang/String;
    .restart local v17    # "bufferDbId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "cs":Landroid/database/Cursor;
    .restart local p2    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    .restart local p3    # "mIsGoforwardSync":Z
    .restart local p4    # "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v1, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_3
    :goto_1
    if-eqz v3, :cond_4

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 804
    .end local v3    # "rcsCs":Landroid/database/Cursor;
    :cond_4
    const-string v0, "_bufferdbid=?"

    .line 805
    .local v0, "select":Ljava/lang/String;
    new-array v2, v2, [Ljava/lang/String;

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v1

    move-object v7, v2

    .line 806
    .local v7, "selectionArgs":[Ljava/lang/String;
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget v2, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    invoke-virtual {v1, v2, v13, v0, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 807
    iget-boolean v1, v9, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_5

    .line 808
    iget v5, v12, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mTableindex:I

    move-object/from16 v1, p0

    move-object v2, v9

    move-wide/from16 v3, v17

    move v6, v8

    move-object/from16 v19, v7

    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .local v19, "selectionArgs":[Ljava/lang/String;
    move/from16 v7, p3

    move/from16 v20, v8

    .end local v8    # "isFt":Z
    .local v20, "isFt":Z
    move-object/from16 v8, v16

    move-object/from16 v21, v9

    .end local v9    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v21, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v9, p4

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_2

    .line 807
    .end local v19    # "selectionArgs":[Ljava/lang/String;
    .end local v20    # "isFt":Z
    .end local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v7    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "isFt":Z
    .restart local v9    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_5
    move-object/from16 v19, v7

    move/from16 v20, v8

    move-object/from16 v21, v9

    .line 811
    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "isFt":Z
    .end local v9    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v19    # "selectionArgs":[Ljava/lang/String;
    .restart local v20    # "isFt":Z
    .restart local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_2
    return-void
.end method

.method public handleNonExistingBufferForDeviceRCSUpdate(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V
    .locals 6
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;

    .line 814
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNonExistingBufferForDeviceRCSUpdate: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 815
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-virtual {v0, v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryIMFTUsingRowId(J)Landroid/database/Cursor;

    move-result-object v0

    .line 816
    .local v0, "rcsCs":Landroid/database/Cursor;
    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 817
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 818
    .local v1, "cv":Landroid/content/ContentValues;
    const-string/jumbo v2, "syncdirection"

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 819
    const-string/jumbo v2, "syncaction"

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 820
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mLine:Ljava/lang/String;

    invoke-virtual {v2, v0, v3, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertToRCSMessagesBufferDB(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 821
    .local v2, "rowId":J
    const-wide/16 v4, 0x1

    cmp-long v4, v2, v4

    if-gez v4, :cond_0

    .line 822
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "handleNonExistingBufferForDeviceRCSUpdate: insert RCS Buffer DB error or meet blocked number!"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 826
    .end local v1    # "cv":Landroid/content/ContentValues;
    .end local v2    # "rowId":J
    :cond_0
    goto :goto_0

    .line 827
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handleNonExistingBufferForDeviceRCSUpdate rowId does not exist: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;->mRowId:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 830
    :goto_0
    if-eqz v0, :cond_2

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 831
    .end local v0    # "rcsCs":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 815
    .restart local v0    # "rcsCs":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "rcsCs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 830
    .restart local v0    # "rcsCs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v2
.end method

.method public handleNormalSyncObjectRcsImdnDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 12
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 317
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleNormalSyncObjectRcsImdnDownload: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    const-wide/16 v0, -0x1

    .line 319
    .local v0, "rowId":J
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_TO:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getPhoneNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 320
    .local v2, "sendUri":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchBufferNotificationUsingImdnAndTelUri(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 321
    .local v3, "cs":Landroid/database/Cursor;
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

    int-to-long v4, v4

    .line 324
    .local v4, "bufferDbId":J
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "handleNormalSyncObjectRcsImdnDownload find bufferDB: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " id: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 326
    const-string v6, "_bufferdbid=?"

    .line 327
    .local v6, "selectUpdate":Ljava/lang/String;
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v7, v8

    .line 328
    .local v7, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v8, Landroid/content/ContentValues;

    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 329
    .local v8, "cv":Landroid/content/ContentValues;
    const-string v9, "lastmodseq"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 330
    const-string/jumbo v9, "res_url"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 331
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 330
    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    const-string/jumbo v9, "parentfolder"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 333
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 332
    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string/jumbo v9, "path"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    const-string v9, "imdn_id"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string/jumbo v9, "syncaction"

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 337
    const-string/jumbo v9, "syncdirection"

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 338
    const-string/jumbo v9, "timestamp"

    .line 339
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    .line 338
    invoke-virtual {v8, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 340
    const-string v9, "displayed"

    iget-object v10, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_STATUS:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v10, "status"

    if-eqz v9, :cond_0

    .line 341
    :try_start_1
    sget-object v9, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 343
    :cond_0
    sget-object v9, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v10, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 345
    :goto_0
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/16 v10, 0xd

    invoke-virtual {v9, v10, v8, v6, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 347
    nop

    .end local v4    # "bufferDbId":J
    .end local v6    # "selectUpdate":Ljava/lang/String;
    .end local v7    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v8    # "cv":Landroid/content/ContentValues;
    goto :goto_1

    .line 348
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "handleNormalSyncObjectRcsImdnDownload: imdn not found"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSimdnToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 351
    :goto_1
    if-eqz v3, :cond_2

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 352
    .end local v3    # "cs":Landroid/database/Cursor;
    :cond_2
    return-wide v0

    .line 320
    .restart local v3    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v4

    .end local v0    # "rowId":J
    .end local v2    # "sendUri":Ljava/lang/String;
    .end local v3    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :try_start_2
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 351
    .restart local v0    # "rowId":J
    .restart local v2    # "sendUri":Ljava/lang/String;
    .restart local v3    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_1
    move-exception v5

    if-eqz v3, :cond_3

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v5
.end method

.method public handleNormalSyncObjectRcsMessageDownload(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J
    .locals 27
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "mIsGoforwardSync"    # Z

    .line 190
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleNormalSyncObjectRcsMessageDownload: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isThumbNailEnabledForRcsFT()Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v3, 0xb

    if-eq v2, v3, :cond_0

    .line 193
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "handleNormalSyncObjectRcsMessageDownload: ft with thumbnail"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-direct/range {p0 .. p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleObjectFtDownloadWithThmbEnabled(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    move-result-wide v0

    return-wide v0

    .line 196
    :cond_0
    const-wide/16 v12, -0x1

    .line 197
    .local v12, "rowId":J
    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v2}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 198
    .local v14, "line":Ljava/lang/String;
    :try_start_0
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v2, v3, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v15, v2

    .line 199
    .local v15, "cs":Landroid/database/Cursor;
    const-wide/16 v2, -0x1

    .line 200
    .local v2, "bufferDbId":J
    if-eqz v15, :cond_a

    :try_start_1
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_a

    .line 201
    const-string v4, "_bufferdbid"

    .line 202
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 201
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v5, v4

    .line 203
    .end local v2    # "bufferDbId":J
    .local v5, "bufferDbId":J
    const-string v2, "_id"

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    move v3, v2

    .line 204
    .local v3, "_id":I
    nop

    .line 205
    invoke-interface {v15, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 204
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v2

    .line 206
    .local v2, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 207
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 206
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v4

    .line 208
    .local v4, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "handleNormalSyncObjectRcsMessageDownload find bufferDB: "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " id: "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    const-string v7, "_bufferdbid=?"

    move-object v9, v7

    .line 211
    .local v9, "selectUpdate":Ljava/lang/String;
    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/String;

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v16

    const/16 v23, 0x0

    aput-object v16, v8, v23

    .line 212
    .local v8, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v16, Landroid/content/ContentValues;

    invoke-direct/range {v16 .. v16}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v24, v16

    .line 213
    .local v24, "cv":Landroid/content/ContentValues;
    const-string v7, "lastmodseq"

    move-object/from16 v16, v2

    .end local v2    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v16, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-wide/from16 v25, v12

    move-object/from16 v12, v24

    .end local v24    # "cv":Landroid/content/ContentValues;
    .local v12, "cv":Landroid/content/ContentValues;
    .local v25, "rowId":J
    :try_start_2
    invoke-virtual {v12, v7, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 214
    const-string/jumbo v2, "res_url"

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 215
    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 214
    invoke-virtual {v12, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    const-string/jumbo v2, "parentfolder"

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 217
    invoke-virtual {v7}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 216
    invoke-virtual {v12, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string/jumbo v2, "path"

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v12, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string v2, "content_type"

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v12, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    const-string/jumbo v2, "status"

    .line 221
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 220
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    sget-object v7, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 222
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v7

    if-eq v2, v7, :cond_2

    const-string v2, "ft_status"

    .line 223
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v15, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    sget-object v7, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 224
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v7

    if-ne v2, v7, :cond_1

    goto :goto_0

    :cond_1
    move-object v13, v4

    move-object/from16 v24, v16

    goto :goto_1

    .line 225
    :cond_2
    :goto_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 226
    .end local v16    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v2    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-object v4, v7

    move-object/from16 v24, v2

    move-object v13, v4

    .line 228
    .end local v2    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v4    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v13, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .local v24, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_1
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v4, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    iget-object v7, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v16, v2

    move/from16 v17, v4

    move-wide/from16 v18, v5

    move-object/from16 v20, v13

    move-object/from16 v21, v24

    move-object/from16 v22, v7

    invoke-virtual/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v7, v2

    .line 230
    .local v7, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 231
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v2

    invoke-interface {v2}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    .line 232
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->isOver72Hours(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 233
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v12, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 234
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2

    .line 235
    :cond_3
    iget-boolean v2, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_4

    .line 236
    iget-object v2, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v12, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 237
    iget-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v12, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 239
    :cond_4
    :goto_2
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v11, v12, v9, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageInBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 241
    if-lez v3, :cond_9

    .line 242
    iget-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 243
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 244
    :cond_5
    iget-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 245
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v3, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    goto :goto_3

    .line 246
    :cond_6
    iget-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 247
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteRCSMessageDb(I)I

    .line 250
    :cond_7
    :goto_3
    const/4 v0, 0x1

    .line 252
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    if-eqz v1, :cond_8

    const/16 v16, 0x1

    goto :goto_4

    :cond_8
    move/from16 v16, v23

    :goto_4
    const/16 v17, 0x0

    .line 250
    move-object/from16 v1, p0

    move-object v2, v7

    move/from16 v18, v3

    .end local v3    # "_id":I
    .local v18, "_id":I
    move-wide v3, v5

    move-wide/from16 v19, v5

    .end local v5    # "bufferDbId":J
    .local v19, "bufferDbId":J
    move v5, v0

    move/from16 v6, v16

    move-object v0, v7

    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v0, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move/from16 v7, p2

    move-object/from16 v16, v8

    .end local v8    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v16, "selectionArgsUpdate":[Ljava/lang/String;
    move-object v8, v14

    move-object/from16 v21, v0

    move-object/from16 v22, v9

    const/4 v0, 0x0

    .end local v0    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v9    # "selectUpdate":Ljava/lang/String;
    .local v21, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v22, "selectUpdate":Ljava/lang/String;
    move-object/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_5

    .line 254
    .end local v16    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v18    # "_id":I
    .end local v19    # "bufferDbId":J
    .end local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v22    # "selectUpdate":Ljava/lang/String;
    .restart local v3    # "_id":I
    .restart local v5    # "bufferDbId":J
    .restart local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v8    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v9    # "selectUpdate":Ljava/lang/String;
    :cond_9
    move/from16 v18, v3

    move-wide/from16 v19, v5

    move-object/from16 v21, v7

    move-object/from16 v16, v8

    move-object/from16 v22, v9

    const/4 v0, 0x0

    .end local v3    # "_id":I
    .end local v5    # "bufferDbId":J
    .end local v7    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v8    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v9    # "selectUpdate":Ljava/lang/String;
    .restart local v16    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v18    # "_id":I
    .restart local v19    # "bufferDbId":J
    .restart local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v22    # "selectUpdate":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "Message app/ImModule do not have such record yet"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    .end local v12    # "cv":Landroid/content/ContentValues;
    .end local v13    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v16    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v18    # "_id":I
    .end local v21    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v22    # "selectUpdate":Ljava/lang/String;
    .end local v24    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :goto_5
    move-wide/from16 v2, v19

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto :goto_6

    .line 198
    .end local v19    # "bufferDbId":J
    .end local v25    # "rowId":J
    .local v12, "rowId":J
    :catchall_0
    move-exception v0

    move-wide/from16 v25, v12

    move-object v1, v0

    .end local v12    # "rowId":J
    .restart local v25    # "rowId":J
    goto/16 :goto_8

    .line 200
    .end local v25    # "rowId":J
    .local v2, "bufferDbId":J
    .restart local v12    # "rowId":J
    :cond_a
    move-wide/from16 v25, v12

    const/4 v0, 0x0

    .line 257
    .end local v12    # "rowId":J
    .restart local v25    # "rowId":J
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "handleNormalSyncObjectRcsMessageDownload: RCS not found"

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    move/from16 v1, p2

    invoke-direct {v10, v11, v14, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleObjectDownloadCrossSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)I

    move-result v4

    .line 260
    .local v4, "contractTypeFromLegacy":I
    const-wide/16 v5, -0x1

    const/4 v7, 0x1

    if-eq v4, v7, :cond_c

    .line 261
    sget-object v7, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v8, "Cross search found"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 262
    nop

    .line 296
    if-eqz v15, :cond_b

    :try_start_3
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3 .. :try_end_3} :catch_0

    .line 262
    :cond_b
    return-wide v5

    .line 264
    :cond_c
    :try_start_4
    iget-object v8, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v8, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchOrCreateSession(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Ljava/lang/String;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 265
    .local v8, "chatId":Ljava/lang/String;
    if-nez v8, :cond_e

    .line 266
    nop

    .line 296
    if-eqz v15, :cond_d

    :try_start_5
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_5 .. :try_end_5} :catch_0

    .line 266
    :cond_d
    return-wide v5

    .line 268
    :cond_e
    :try_start_6
    iget-object v5, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v6, 0x0

    invoke-virtual {v5, v11, v8, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSMessageToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v5

    .line 270
    .local v5, "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-wide v12, v5, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    move-wide v2, v12

    .line 271
    iget-object v9, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v9, v11, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 274
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v9

    invoke-interface {v9}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->alwaysInsertMsgWhenNonExist()Z

    move-result v9

    if-eqz v9, :cond_f

    .line 275
    iget v9, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v9

    iget v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    .line 276
    invoke-virtual {v10, v12, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v12

    iget-wide v0, v5, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    .line 275
    invoke-virtual {v10, v9, v12, v0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 279
    .end local v4    # "contractTypeFromLegacy":I
    .end local v5    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v8    # "chatId":Ljava/lang/String;
    :cond_f
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    .line 280
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->isOver72Hours(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 281
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "RCS message over 72 hours"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    iget-object v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 283
    iget v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v0

    .line 284
    invoke-virtual {v10, v7, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v1

    .line 283
    invoke-virtual {v10, v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_7

    .line 287
    :cond_10
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 288
    .local v0, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/16 v17, 0x1

    iget-object v5, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    move-object/from16 v16, v4

    move-wide/from16 v18, v2

    move/from16 v20, p2

    move-object/from16 v21, v5

    invoke-direct/range {v16 .. v21}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 293
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 296
    .end local v0    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    .end local v2    # "bufferDbId":J
    :cond_11
    :goto_7
    if-eqz v15, :cond_12

    const/4 v0, 0x0

    :try_start_7
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_7 .. :try_end_7} :catch_0

    .line 298
    .end local v15    # "cs":Landroid/database/Cursor;
    :cond_12
    goto :goto_a

    .line 198
    .restart local v15    # "cs":Landroid/database/Cursor;
    :catchall_1
    move-exception v0

    move-object v1, v0

    .end local v14    # "line":Ljava/lang/String;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local v25    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    :goto_8
    :try_start_8
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 296
    .restart local v14    # "line":Ljava/lang/String;
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v25    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v15, :cond_13

    :try_start_9
    invoke-static {v1, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v14    # "line":Ljava/lang/String;
    .end local v25    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    :cond_13
    throw v2
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_9 .. :try_end_9} :catch_0

    .end local v15    # "cs":Landroid/database/Cursor;
    .restart local v14    # "line":Ljava/lang/String;
    .restart local v25    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catch_0
    move-exception v0

    goto :goto_9

    .end local v25    # "rowId":J
    .restart local v12    # "rowId":J
    :catch_1
    move-exception v0

    move-wide/from16 v25, v12

    .line 297
    .end local v12    # "rowId":J
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v25    # "rowId":J
    :goto_9
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nullpointer or ArrayIndexOutOfBounds Exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_a
    return-wide v25
.end method

.method public handleObjectRCSIMDNCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 16
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 679
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleObjectRCSIMDNCloudSearch: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    const-wide/16 v3, -0x1

    .line 695
    .local v3, "rowId":J
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 696
    .local v5, "line":Ljava/lang/String;
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_TO:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getPhoneNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 697
    .local v6, "sendUri":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v0, v7, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchBufferNotificationUsingImdnAndTelUri(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 698
    .local v7, "cs":Landroid/database/Cursor;
    const/4 v0, 0x0

    const/16 v8, 0xd

    if-eqz v7, :cond_3

    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_3

    .line 699
    const-string v9, "delivered"

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_STATUS:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string/jumbo v10, "status"

    if-eqz v9, :cond_0

    .line 700
    :try_start_1
    invoke-interface {v7, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v7, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    sget-object v11, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v11

    if-ne v9, v11, :cond_0

    .line 701
    sget-object v8, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v9, "delivered comes after displayed, shouldn\'t update"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 702
    nop

    .line 753
    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 702
    return-wide v3

    .line 704
    :cond_0
    :try_start_2
    const-string v9, "_bufferdbid"

    invoke-interface {v7, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v7, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    int-to-long v11, v9

    .line 705
    .local v11, "id":J
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "handleObjectRCSCloudSearch: imdn found: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    const-string v9, "_bufferdbid=?"

    .line 707
    .local v9, "selectUpdate":Ljava/lang/String;
    const/4 v13, 0x1

    new-array v13, v13, [Ljava/lang/String;

    const/4 v14, 0x0

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v13, v14

    .line 708
    .local v13, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v14, Landroid/content/ContentValues;

    invoke-direct {v14}, Landroid/content/ContentValues;-><init>()V

    .line 709
    .local v14, "cv":Landroid/content/ContentValues;
    const-string v15, "lastmodseq"

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    invoke-virtual {v14, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 710
    const-string/jumbo v0, "res_url"

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 711
    invoke-virtual {v15}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 710
    invoke-virtual {v14, v0, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 712
    const-string/jumbo v0, "parentfolder"

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 713
    invoke-virtual {v15}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 712
    invoke-virtual {v14, v0, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    const-string/jumbo v0, "path"

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v0, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 715
    const-string/jumbo v0, "syncaction"

    sget-object v15, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v14, v0, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 716
    const-string/jumbo v0, "syncdirection"

    sget-object v15, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v15}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v14, v0, v15}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 718
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isStoreImdnEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 719
    const-string v0, "displayed"

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_STATUS:Ljava/lang/String;

    invoke-virtual {v0, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 720
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v14, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 722
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v14, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 724
    :goto_0
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v8, v14, v9, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 726
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v0, v10, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSNotificationUsingImsdId(Ljava/lang/String;Landroid/content/ContentValues;)I

    goto :goto_1

    .line 728
    :cond_2
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v8, v14, v9, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 731
    :goto_1
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v0, v2, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 733
    nop

    .end local v9    # "selectUpdate":Ljava/lang/String;
    .end local v11    # "id":J
    .end local v13    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v14    # "cv":Landroid/content/ContentValues;
    goto :goto_2

    .line 734
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v9, "handleObjectRCSCloudSearch: imdn not found: "

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSimdnToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J

    .line 736
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v0, v2, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 739
    :goto_2
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v0, v8, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-object v8, v0

    .line 740
    .local v8, "csRcsmessage":Landroid/database/Cursor;
    if-eqz v8, :cond_4

    :try_start_3
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 741
    const-string v0, "not_displayed_counter"

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v8, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 742
    .local v0, "notDisplayedCnt":I
    const-string v9, "disposition_notification_status"

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    .line 743
    .local v9, "displayStatus":I
    iget-object v10, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v10, v11, v0, v9, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRcsMessageBufferDbIfNewIMDNReceived(Ljava/lang/String;IILcom/sec/internal/ims/cmstore/params/ParamOMAObject;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    .line 739
    .end local v0    # "notDisplayedCnt":I
    .end local v9    # "displayStatus":I
    :catchall_0
    move-exception v0

    move-object v9, v0

    .end local v3    # "rowId":J
    .end local v5    # "line":Ljava/lang/String;
    .end local v6    # "sendUri":Ljava/lang/String;
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local v8    # "csRcsmessage":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :try_start_4
    throw v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 745
    .restart local v3    # "rowId":J
    .restart local v5    # "line":Ljava/lang/String;
    .restart local v6    # "sendUri":Ljava/lang/String;
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local v8    # "csRcsmessage":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_1
    move-exception v0

    move-object v10, v0

    :try_start_5
    invoke-static {v9, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "rowId":J
    .end local v5    # "line":Ljava/lang/String;
    .end local v6    # "sendUri":Ljava/lang/String;
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    throw v10

    .restart local v3    # "rowId":J
    .restart local v5    # "line":Ljava/lang/String;
    .restart local v6    # "sendUri":Ljava/lang/String;
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :cond_4
    :goto_3
    if-eqz v8, :cond_5

    const/4 v0, 0x0

    invoke-static {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 746
    .end local v8    # "csRcsmessage":Landroid/database/Cursor;
    :cond_5
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isStoreImdnEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 747
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRcsDBMessageUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object v8, v0

    .line 748
    .local v8, "rcsMessage":Landroid/database/Cursor;
    if-eqz v8, :cond_6

    :try_start_6
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 749
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryBufferDbandUpdateRcsMessageDb(Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_4

    .line 747
    :catchall_2
    move-exception v0

    move-object v9, v0

    .end local v3    # "rowId":J
    .end local v5    # "line":Ljava/lang/String;
    .end local v6    # "sendUri":Ljava/lang/String;
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local v8    # "rcsMessage":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :try_start_7
    throw v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 751
    .restart local v3    # "rowId":J
    .restart local v5    # "line":Ljava/lang/String;
    .restart local v6    # "sendUri":Ljava/lang/String;
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local v8    # "rcsMessage":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_3
    move-exception v0

    move-object v10, v0

    :try_start_8
    invoke-static {v9, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "rowId":J
    .end local v5    # "line":Ljava/lang/String;
    .end local v6    # "sendUri":Ljava/lang/String;
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    throw v10

    .restart local v3    # "rowId":J
    .restart local v5    # "line":Ljava/lang/String;
    .restart local v6    # "sendUri":Ljava/lang/String;
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :cond_6
    :goto_4
    if-eqz v8, :cond_7

    const/4 v0, 0x0

    invoke-static {v0, v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 753
    .end local v8    # "rcsMessage":Landroid/database/Cursor;
    :cond_7
    if-eqz v7, :cond_8

    const/4 v0, 0x0

    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 754
    .end local v7    # "cs":Landroid/database/Cursor;
    :cond_8
    return-wide v3

    .line 697
    .restart local v7    # "cs":Landroid/database/Cursor;
    :catchall_4
    move-exception v0

    move-object v8, v0

    .end local v3    # "rowId":J
    .end local v5    # "line":Ljava/lang/String;
    .end local v6    # "sendUri":Ljava/lang/String;
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :try_start_9
    throw v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 753
    .restart local v3    # "rowId":J
    .restart local v5    # "line":Ljava/lang/String;
    .restart local v6    # "sendUri":Ljava/lang/String;
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    :catchall_5
    move-exception v0

    move-object v9, v0

    if-eqz v7, :cond_9

    invoke-static {v8, v7}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_9
    throw v9
.end method

.method public handleObjectRCSMessageCloudSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Z)J
    .locals 33
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "mIsGoforwardSync"    # Z

    .line 524
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    const-string/jumbo v0, "status"

    const-string/jumbo v1, "syncdirection"

    const-string/jumbo v2, "syncaction"

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleObjectRCSMessageCloudSearch: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    const-wide/16 v12, -0x1

    .line 554
    .local v12, "rowId":J
    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 555
    .local v14, "line":Ljava/lang/String;
    :try_start_0
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v3, v4, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v15, v3

    .line 556
    .local v15, "cs":Landroid/database/Cursor;
    const/4 v3, 0x1

    if-eqz v15, :cond_4

    :try_start_1
    invoke-interface {v15}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 557
    const-string v4, "_bufferdbid"

    .line 558
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 557
    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    int-to-long v7, v4

    .line 559
    .local v7, "bufferid":J
    nop

    .line 560
    invoke-interface {v15, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 559
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v21

    .line 561
    .local v21, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 562
    invoke-interface {v15, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 561
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v20

    .line 563
    .local v20, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v4, "_id"

    invoke-interface {v15, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v15, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    move v6, v4

    .line 564
    .local v6, "_id":I
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "handleObjectRCSCloudSearch: RCS found: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    const-string v4, "_bufferdbid=?"

    move-object v9, v4

    .line 566
    .local v9, "selectUpdate":Ljava/lang/String;
    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x0

    aput-object v5, v4, v3

    move-object v5, v4

    .line 567
    .local v5, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 568
    .local v4, "cv":Landroid/content/ContentValues;
    new-instance v3, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-wide/from16 v29, v12

    .end local v12    # "rowId":J
    .local v29, "rowId":J
    :try_start_2
    sget-object v12, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v3, v12, v13}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 570
    .local v3, "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const/4 v12, 0x0

    iput-boolean v12, v3, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    .line 573
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    .line 574
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v12, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    const/4 v13, 0x1

    invoke-virtual {v3, v13, v0, v12}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->setIsChangedActionAndDirection(ZLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;)V

    .line 576
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteRCSMessageDb(I)I

    move-object v0, v3

    goto :goto_0

    .line 577
    :cond_0
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 578
    invoke-interface {v15, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v15, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    sget-object v13, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 580
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v13

    if-eq v12, v13, :cond_1

    .line 582
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 583
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 582
    invoke-virtual {v4, v0, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 584
    const-string v0, "disposition_notification_status"

    sget-object v12, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 586
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 584
    invoke-virtual {v4, v0, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 587
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, v6, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    .line 595
    :cond_1
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    sget-object v22, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v16, v0

    move/from16 v17, v12

    move-wide/from16 v18, v7

    invoke-virtual/range {v16 .. v22}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v0

    .end local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v0, "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_0

    .line 598
    .end local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_2
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    sget-object v28, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object/from16 v22, v0

    move/from16 v23, v12

    move-wide/from16 v24, v7

    move-object/from16 v26, v20

    move-object/from16 v27, v21

    invoke-virtual/range {v22 .. v28}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v0

    .line 602
    .end local v3    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    const-string v3, "lastmodseq"

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    invoke-virtual {v4, v3, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 603
    const-string/jumbo v3, "res_url"

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 604
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 603
    invoke-virtual {v4, v3, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string/jumbo v3, "parentfolder"

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 606
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 605
    invoke-virtual {v4, v3, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 607
    const-string/jumbo v3, "path"

    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v3, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 609
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v12, 0x1

    invoke-virtual {v3, v11, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 611
    iget-boolean v3, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v3, :cond_3

    .line 612
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 613
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 614
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v4, v9, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 616
    const/4 v12, 0x1

    const/4 v13, 0x0

    iget-boolean v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z

    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    const/16 v16, 0x0

    move-object/from16 v1, p0

    move-object/from16 v17, v2

    move-object v2, v0

    move/from16 v18, v3

    move-object/from16 v31, v4

    .end local v4    # "cv":Landroid/content/ContentValues;
    .local v31, "cv":Landroid/content/ContentValues;
    move-wide v3, v7

    move-object/from16 v32, v5

    .end local v5    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v32, "selectionArgsUpdate":[Ljava/lang/String;
    move v5, v12

    move v12, v6

    .end local v6    # "_id":I
    .local v12, "_id":I
    move v6, v13

    move-wide/from16 v22, v7

    .end local v7    # "bufferid":J
    .local v22, "bufferid":J
    move/from16 v7, v18

    move-object/from16 v8, v17

    move-object/from16 v17, v0

    move-object v13, v9

    const/4 v0, 0x0

    .end local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v9    # "selectUpdate":Ljava/lang/String;
    .local v13, "selectUpdate":Ljava/lang/String;
    .local v17, "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v9, v16

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 620
    .end local v12    # "_id":I
    .end local v13    # "selectUpdate":Ljava/lang/String;
    .end local v17    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v22    # "bufferid":J
    .end local v31    # "cv":Landroid/content/ContentValues;
    .end local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v4    # "cv":Landroid/content/ContentValues;
    .restart local v5    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v6    # "_id":I
    .restart local v7    # "bufferid":J
    .restart local v9    # "selectUpdate":Ljava/lang/String;
    :cond_3
    move-object/from16 v17, v0

    move-object/from16 v31, v4

    move-object/from16 v32, v5

    move v12, v6

    move-wide/from16 v22, v7

    move-object v13, v9

    const/4 v0, 0x0

    .end local v0    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v5    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v6    # "_id":I
    .end local v7    # "bufferid":J
    .end local v9    # "selectUpdate":Ljava/lang/String;
    .restart local v12    # "_id":I
    .restart local v13    # "selectUpdate":Ljava/lang/String;
    .restart local v17    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v22    # "bufferid":J
    .restart local v31    # "cv":Landroid/content/ContentValues;
    .restart local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "flagsetresult.mIsChanged: false - don\'t update sync action or direction"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    move-object/from16 v3, v31

    move-object/from16 v2, v32

    const/4 v4, 0x1

    .end local v31    # "cv":Landroid/content/ContentValues;
    .end local v32    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v2, "selectionArgsUpdate":[Ljava/lang/String;
    .local v3, "cv":Landroid/content/ContentValues;
    invoke-virtual {v1, v4, v3, v13, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 626
    .end local v2    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v12    # "_id":I
    .end local v13    # "selectUpdate":Ljava/lang/String;
    .end local v17    # "flagsetresult":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v20    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v21    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v22    # "bufferid":J
    :goto_1
    move/from16 v12, p2

    goto/16 :goto_6

    .line 555
    .end local v29    # "rowId":J
    .local v12, "rowId":J
    :catchall_0
    move-exception v0

    move-wide/from16 v29, v12

    move/from16 v12, p2

    move-object v1, v0

    .end local v12    # "rowId":J
    .restart local v29    # "rowId":J
    goto/16 :goto_8

    .line 556
    .end local v29    # "rowId":J
    .restart local v12    # "rowId":J
    :cond_4
    move-wide/from16 v29, v12

    const/4 v0, 0x0

    .line 627
    .end local v12    # "rowId":J
    .restart local v29    # "rowId":J
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "handleObjectRCSCloudSearch: RCS not found: "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 628
    move/from16 v12, p2

    :try_start_3
    invoke-direct {v10, v11, v14, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleObjectDownloadCrossSearch(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)I

    move-result v1

    move v13, v1

    .line 630
    .local v13, "contractTypeFromLegacy":I
    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    if-eq v13, v3, :cond_6

    .line 631
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "Cross search found"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 632
    nop

    .line 672
    if-eqz v15, :cond_5

    :try_start_4
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_4 .. :try_end_4} :catch_0

    .line 632
    :cond_5
    return-wide v1

    .line 634
    :cond_6
    :try_start_5
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v3, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchOrCreateSession(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Ljava/lang/String;

    move-result-object v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object v9, v3

    .line 635
    .local v9, "chatId":Ljava/lang/String;
    if-nez v9, :cond_8

    .line 636
    nop

    .line 672
    if-eqz v15, :cond_7

    :try_start_6
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_6 .. :try_end_6} :catch_0

    .line 636
    :cond_7
    return-wide v1

    .line 638
    :cond_8
    :try_start_7
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v11, v9, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSMessageToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v1

    move-object v8, v1

    .line 640
    .local v8, "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-wide v1, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    move-wide/from16 v16, v1

    .line 641
    .end local v29    # "rowId":J
    .local v16, "rowId":J
    :try_start_8
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v11, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertSummaryDbUsingObjectIfNonExist(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;I)J

    .line 643
    const-wide/16 v1, 0x0

    cmp-long v1, v16, v1

    if-lez v1, :cond_c

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iget-object v2, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iget-object v2, v8, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 644
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_2

    :cond_9
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    goto :goto_3

    .line 645
    :cond_a
    :goto_2
    iget-object v1, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 646
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/16 v18, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v3, v16

    move/from16 v7, p2

    move-object/from16 v19, v8

    .end local v8    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v19, "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object v8, v14

    move-object/from16 v20, v9

    .end local v9    # "chatId":Ljava/lang/String;
    .local v20, "chatId":Ljava/lang/String;
    move-object/from16 v9, v18

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_4

    .line 652
    .end local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v20    # "chatId":Ljava/lang/String;
    .restart local v8    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v9    # "chatId":Ljava/lang/String;
    :cond_b
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    .end local v8    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v9    # "chatId":Ljava/lang/String;
    .restart local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v20    # "chatId":Ljava/lang/String;
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v9, 0x0

    move-object/from16 v1, p0

    move-wide/from16 v3, v16

    move/from16 v7, p2

    move-object v8, v14

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_4

    .line 643
    .end local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v20    # "chatId":Ljava/lang/String;
    .restart local v8    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v9    # "chatId":Ljava/lang/String;
    :cond_c
    move-object/from16 v19, v8

    move-object/from16 v20, v9

    .line 659
    .end local v8    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v9    # "chatId":Ljava/lang/String;
    .restart local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v20    # "chatId":Ljava/lang/String;
    :goto_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v2, "insertRCSMessageToBufferDBUsingObject failure"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    :goto_4
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    .line 662
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    .line 661
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryImdnBufferDBandUpdateRcsMessageBufferDb(Ljava/lang/String;I)I

    .line 664
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isStoreImdnEnabled()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 665
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v2, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRcsDBMessageUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 666
    .local v1, "rcsMessage":Landroid/database/Cursor;
    if-eqz v1, :cond_d

    :try_start_9
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_d

    .line 667
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v3, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryBufferDbandUpdateRcsMessageDb(Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_5

    .line 665
    :catchall_1
    move-exception v0

    move-object v2, v0

    .end local v1    # "rcsMessage":Landroid/database/Cursor;
    .end local v13    # "contractTypeFromLegacy":I
    .end local v14    # "line":Ljava/lang/String;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local v16    # "rowId":J
    .end local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v20    # "chatId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_a
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 669
    .restart local v1    # "rcsMessage":Landroid/database/Cursor;
    .restart local v13    # "contractTypeFromLegacy":I
    .restart local v14    # "line":Ljava/lang/String;
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v16    # "rowId":J
    .restart local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .restart local v20    # "chatId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_2
    move-exception v0

    move-object v3, v0

    :try_start_b
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v14    # "line":Ljava/lang/String;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local v16    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    throw v3

    .restart local v14    # "line":Ljava/lang/String;
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v16    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :cond_d
    :goto_5
    if-eqz v1, :cond_e

    invoke-static {v0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 672
    .end local v1    # "rcsMessage":Landroid/database/Cursor;
    .end local v13    # "contractTypeFromLegacy":I
    .end local v19    # "result":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v20    # "chatId":Ljava/lang/String;
    :cond_e
    move-wide/from16 v29, v16

    .end local v16    # "rowId":J
    .restart local v29    # "rowId":J
    :goto_6
    if-eqz v15, :cond_f

    :try_start_c
    invoke-static {v0, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_c .. :try_end_c} :catch_0

    .line 674
    .end local v15    # "cs":Landroid/database/Cursor;
    :cond_f
    goto :goto_a

    .line 555
    .end local v29    # "rowId":J
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v16    # "rowId":J
    :catchall_3
    move-exception v0

    move-object v1, v0

    move-wide/from16 v29, v16

    goto :goto_8

    .end local v16    # "rowId":J
    .restart local v29    # "rowId":J
    :catchall_4
    move-exception v0

    goto :goto_7

    :catchall_5
    move-exception v0

    move/from16 v12, p2

    :goto_7
    move-object v1, v0

    .end local v14    # "line":Ljava/lang/String;
    .end local v15    # "cs":Landroid/database/Cursor;
    .end local v29    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    :goto_8
    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 672
    .restart local v14    # "line":Ljava/lang/String;
    .restart local v15    # "cs":Landroid/database/Cursor;
    .restart local v29    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_6
    move-exception v0

    move-object v2, v0

    if-eqz v15, :cond_10

    :try_start_e
    invoke-static {v1, v15}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v14    # "line":Ljava/lang/String;
    .end local v29    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .end local p2    # "mIsGoforwardSync":Z
    :cond_10
    throw v2
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_e} :catch_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_e .. :try_end_e} :catch_0

    .end local v15    # "cs":Landroid/database/Cursor;
    .restart local v14    # "line":Ljava/lang/String;
    .restart local v29    # "rowId":J
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "objt":Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .restart local p2    # "mIsGoforwardSync":Z
    :catch_0
    move-exception v0

    goto :goto_9

    .end local v29    # "rowId":J
    .restart local v12    # "rowId":J
    :catch_1
    move-exception v0

    move-wide/from16 v29, v12

    move/from16 v12, p2

    .line 673
    .end local v12    # "rowId":J
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v29    # "rowId":J
    :goto_9
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "nullpointer or ArrayIndexOutOfBoundsException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_a
    return-wide v29
.end method

.method public insertAllSessionToRCSSessionBufferDB(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 1445
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertAllToRCSSessionBufferDB(Landroid/database/Cursor;)V

    .line 1446
    return-void
.end method

.method public notifyMsgAppDeleteFail(IJLjava/lang/String;)V
    .locals 6
    .param p1, "dbIndex"    # I
    .param p2, "bufferDbId"    # J
    .param p4, "line"    # Ljava/lang/String;

    .line 2134
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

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

    .line 2135
    invoke-static {p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2134
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2136
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 2137
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 2138
    .local v0, "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    .line 2139
    .local v1, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v3, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2140
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 2141
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 2143
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2141
    const-string v4, "MessageApp"

    const-string v5, "CHAT"

    invoke-interface {v2, v4, v5, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyAppCloudDeleteFail(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2145
    .end local v0    # "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    .end local v1    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_0
    return-void
.end method

.method public notifyMsgAppFetchBuffer(Landroid/content/ContentValues;I)V
    .locals 7
    .param p1, "cv"    # Landroid/content/ContentValues;
    .param p2, "type"    # I

    .line 1383
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyMsgAppFetchBuffer type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1384
    const/16 v0, 0xa

    if-ne p2, v0, :cond_0

    .line 1385
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "notify message app to fetch RCS session"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1386
    const-string v0, "chat_id"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1387
    .local v0, "chatId":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyMsgAppFetchBuffer, chatId : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1388
    new-instance v1, Lcom/google/gson/JsonArray;

    invoke-direct {v1}, Lcom/google/gson/JsonArray;-><init>()V

    .line 1389
    .local v1, "jsonArrayRowIdsSession":Lcom/google/gson/JsonArray;
    new-instance v2, Lcom/google/gson/JsonObject;

    invoke-direct {v2}, Lcom/google/gson/JsonObject;-><init>()V

    .line 1391
    .local v2, "jsobjct":Lcom/google/gson/JsonObject;
    const-string v3, "chatId"

    invoke-virtual {v2, v3, v0}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1392
    invoke-virtual {v1, v2}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 1394
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 1395
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notify message app: Session: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1396
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1399
    invoke-virtual {v1}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1396
    const-string v5, "MessageApp"

    const-string v6, "SESSION"

    invoke-interface {v3, v5, v6, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1402
    .end local v0    # "chatId":Ljava/lang/String;
    .end local v1    # "jsonArrayRowIdsSession":Lcom/google/gson/JsonArray;
    .end local v2    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_0
    return-void
.end method

.method public notifyMsgAppFetchBuffer(Landroid/database/Cursor;I)V
    .locals 16
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "type"    # I

    .line 1326
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyMsgAppFetchBuffer: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1327
    const/4 v3, 0x1

    if-ne v2, v3, :cond_7

    .line 1328
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v5, "notifying message app to fetch RCS"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    new-instance v4, Lcom/google/gson/JsonArray;

    invoke-direct {v4}, Lcom/google/gson/JsonArray;-><init>()V

    .line 1330
    .local v4, "jsonArrayRowIdsCHAT":Lcom/google/gson/JsonArray;
    new-instance v5, Lcom/google/gson/JsonArray;

    invoke-direct {v5}, Lcom/google/gson/JsonArray;-><init>()V

    .line 1332
    .local v5, "jsonArrayRowIdsFT":Lcom/google/gson/JsonArray;
    :goto_0
    nop

    .line 1333
    const-string v6, "_bufferdbid"

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1332
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1334
    .local v6, "bufferDBid":I
    const-string v7, "file_path"

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1335
    .local v7, "filepath":Ljava/lang/String;
    nop

    .line 1336
    const-string/jumbo v8, "thumbnail_path"

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 1335
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1337
    .local v8, "filepaththumbnail":Ljava/lang/String;
    const-string v9, "id"

    if-eqz v7, :cond_0

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    if-gt v10, v3, :cond_1

    :cond_0
    if-eqz v8, :cond_2

    .line 1338
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v3, :cond_2

    .line 1339
    :cond_1
    new-instance v10, Lcom/google/gson/JsonObject;

    invoke-direct {v10}, Lcom/google/gson/JsonObject;-><init>()V

    .line 1340
    .local v10, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v9, v11}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1341
    invoke-virtual {v5, v10}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 1342
    .end local v10    # "jsobjct":Lcom/google/gson/JsonObject;
    goto :goto_1

    .line 1343
    :cond_2
    new-instance v10, Lcom/google/gson/JsonObject;

    invoke-direct {v10}, Lcom/google/gson/JsonObject;-><init>()V

    .line 1344
    .restart local v10    # "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v9, v11}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1345
    invoke-virtual {v4, v10}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 1349
    .end local v10    # "jsobjct":Lcom/google/gson/JsonObject;
    :goto_1
    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->size()I

    move-result v9

    iget v10, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMaxNumMsgsNotifyAppInIntent:I

    const-string v11, "CHAT"

    const-string v12, "notify message app: CHAT: "

    const-string v13, "MessageApp"

    if-ne v9, v10, :cond_3

    .line 1350
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1351
    iget-object v9, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1354
    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1351
    invoke-interface {v9, v13, v11, v10}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1355
    new-instance v9, Lcom/google/gson/JsonArray;

    invoke-direct {v9}, Lcom/google/gson/JsonArray;-><init>()V

    move-object v4, v9

    .line 1357
    :cond_3
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v9

    iget v10, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mMaxNumMsgsNotifyAppInIntent:I

    const-string v14, "FT"

    const-string v15, "notify message app: FT: "

    if-ne v9, v10, :cond_4

    .line 1358
    sget-object v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1362
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1359
    invoke-interface {v3, v13, v14, v9}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1363
    new-instance v3, Lcom/google/gson/JsonArray;

    invoke-direct {v3}, Lcom/google/gson/JsonArray;-><init>()V

    move-object v5, v3

    .line 1365
    .end local v6    # "bufferDBid":I
    .end local v7    # "filepath":Ljava/lang/String;
    .end local v8    # "filepaththumbnail":Ljava/lang/String;
    :cond_4
    invoke-interface/range {p1 .. p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_6

    .line 1366
    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    if-lez v3, :cond_5

    .line 1367
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1368
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1371
    invoke-virtual {v4}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1368
    invoke-interface {v3, v13, v11, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1373
    :cond_5
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    if-lez v3, :cond_7

    .line 1374
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1375
    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 1377
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1375
    invoke-interface {v3, v13, v14, v6}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1365
    :cond_6
    const/4 v3, 0x1

    goto/16 :goto_0

    .line 1380
    .end local v4    # "jsonArrayRowIdsCHAT":Lcom/google/gson/JsonArray;
    .end local v5    # "jsonArrayRowIdsFT":Lcom/google/gson/JsonArray;
    :cond_7
    :goto_2
    return-void
.end method

.method public onAppOperationReceived(Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 11
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;
    .param p2, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 1585
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onAppOperationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1586
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1587
    .local v0, "actionFlag":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag:[I

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4

    const/4 v2, 0x2

    if-eq v1, v2, :cond_3

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 1601
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1602
    goto :goto_0

    .line 1598
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1599
    goto :goto_0

    .line 1595
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1596
    goto :goto_0

    .line 1592
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1593
    goto :goto_0

    .line 1589
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1590
    nop

    .line 1606
    :goto_0
    new-instance v10, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;

    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mDataContractType:I

    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mRowId:I

    int-to-long v5, v1

    iget-object v7, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mChatId:Ljava/lang/String;

    iget-object v8, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mCorrelationId:Ljava/lang/String;

    iget-object v9, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mLine:Ljava/lang/String;

    move-object v1, v10

    move-object v3, v0

    invoke-direct/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;-><init>(ILcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1610
    .local v1, "imftpara":Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->Download:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamAppJsonValue;->mOperation:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$MsgOperationFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1611
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onDownloadRequestFromApp(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;)V

    goto :goto_1

    .line 1613
    :cond_5
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, p2}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onUpdateFromDeviceIMFT(Lcom/sec/internal/ims/cmstore/params/DeviceIMFTUpdateParam;ZLcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1615
    :goto_1
    return-void
.end method

.method public onCloudUpdateFlagSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 25
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 1489
    move-object/from16 v10, p0

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCloudUpdateFlagSuccess: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1490
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 1491
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1490
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .line 1492
    .local v12, "cs":Landroid/database/Cursor;
    if-eqz v12, :cond_4

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1493
    nop

    .line 1494
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1493
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v2

    move-object v9, v2

    .line 1495
    .local v9, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 1496
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1495
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v17

    .line 1497
    .local v17, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v2, "linenum"

    .line 1498
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 1497
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1500
    .local v8, "line":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1501
    iget-object v13, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    .line 1502
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v19, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetDelete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 1501
    move-wide v15, v2

    move-object/from16 v18, v9

    invoke-virtual/range {v13 .. v19}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v13, v2

    .local v2, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    goto :goto_0

    .line 1504
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2, v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1505
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    .line 1506
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v24, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->SetRead:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 1505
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

    .line 1509
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :cond_1
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v3, v4}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 1510
    .restart local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudUpdateFlagSuccess: something wrong not processed cloud callback"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v13, v2

    .line 1514
    .end local v2    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .local v13, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    :goto_0
    iget-boolean v2, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_2

    .line 1515
    const-string v2, "_bufferdbid=?"

    .line 1516
    .local v2, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 1517
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v5

    iget-wide v5, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1516
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 1518
    .local v3, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 1519
    .local v4, "cv":Landroid/content/ContentValues;
    iget-object v5, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1520
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1521
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v0, v1, v4, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1524
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v3    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v4    # "cv":Landroid/content/ContentValues;
    :cond_2
    iget-object v0, v13, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1525
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-wide v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1526
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v6, 0x0

    const/4 v0, 0x0

    .line 1525
    move-object/from16 v1, p0

    move-object v2, v13

    move/from16 v7, p2

    move-object v14, v9

    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v14, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move-object v9, v0

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 1524
    .end local v14    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .restart local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_3
    move-object v14, v9

    .line 1529
    .end local v8    # "line":Ljava/lang/String;
    .end local v9    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .end local v13    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v17    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    :goto_1
    goto :goto_2

    .line 1530
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCloudUpdateFlagSuccess: something wrong db not foundable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1532
    :goto_2
    if-eqz v12, :cond_5

    const/4 v0, 0x0

    invoke-static {v0, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1533
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_5
    return-void

    .line 1490
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1532
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_6

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_6
    throw v2
.end method

.method public onCloudUploadSuccess(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 21
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 1536
    move-object/from16 v10, p0

    const-string/jumbo v0, "syncdirection"

    const-string/jumbo v1, "syncaction"

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onCloudUploadSuccess: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1537
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v2

    if-nez v2, :cond_0

    .line 1538
    return-void

    .line 1540
    :cond_0
    iget-object v2, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 1541
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v4

    iget-wide v4, v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1540
    invoke-virtual {v2, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .local v12, "cs":Landroid/database/Cursor;
    const/4 v13, 0x0

    .line 1542
    if-eqz v12, :cond_3

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1543
    nop

    .line 1544
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1543
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 1545
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 1546
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v12, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1545
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v18

    .line 1547
    .local v18, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    iget-object v14, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    .line 1548
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    sget-object v20, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;->Inserted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;

    .line 1547
    move-wide/from16 v16, v2

    invoke-virtual/range {v14 .. v20}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$CloudResponseFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v2

    move-object v14, v2

    .line 1550
    .local v14, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const-string v2, "linenum"

    .line 1551
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 1550
    invoke-interface {v12, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1552
    .local v8, "line":Ljava/lang/String;
    iget-boolean v2, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v2, :cond_1

    .line 1553
    const-string v2, "_bufferdbid=?"

    .line 1554
    .local v2, "selectUpdate":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    .line 1555
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v6

    iget-wide v6, v6, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1554
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    .line 1556
    .local v4, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 1557
    .local v5, "cv":Landroid/content/ContentValues;
    iget-object v6, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1558
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v5, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1559
    const-string/jumbo v0, "res_url"

    .line 1560
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1559
    invoke-virtual {v5, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1561
    const-string/jumbo v0, "path"

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->path:Ljava/lang/String;

    invoke-virtual {v5, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1562
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget v1, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v0, v1, v5, v2, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1564
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    .line 1565
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getReference()Lcom/sec/internal/omanetapi/nms/data/Reference;

    move-result-object v1

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/Reference;->resourceURL:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1564
    invoke-virtual {v0, v1, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->insertResUrlinSummaryIfNonExist(Ljava/lang/String;I)J

    .line 1568
    .end local v2    # "selectUpdate":Ljava/lang/String;
    .end local v4    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v5    # "cv":Landroid/content/ContentValues;
    :cond_1
    iget-object v0, v14, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1569
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-wide v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1570
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v6, 0x0

    const/4 v9, 0x0

    .line 1569
    move-object/from16 v1, p0

    move-object v2, v14

    move/from16 v7, p2

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1573
    .end local v8    # "line":Ljava/lang/String;
    .end local v14    # "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v18    # "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    .end local v19    # "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    :cond_2
    goto :goto_0

    .line 1574
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onCloudUpdateFlagSuccess: something wrong db not foundable"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1576
    :goto_0
    if-eqz v12, :cond_4

    invoke-static {v13, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1577
    .end local v12    # "cs":Landroid/database/Cursor;
    :cond_4
    return-void

    .line 1540
    .restart local v12    # "cs":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1576
    .restart local v12    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_5

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_5
    throw v2
.end method

.method public onNmsEventChangedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    .locals 25
    .param p1, "rcsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 357
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjBufferDbRcsAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    nop

    .line 359
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 358
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    .line 360
    .local v7, "bufferDbId":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v2, v0

    .line 361
    .local v2, "_id":J
    const-string v0, "is_filetransfer"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    .line 362
    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v1

    .line 363
    .local v5, "isFt":Z
    :goto_0
    nop

    .line 364
    const-string v0, "linenum"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 363
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 365
    .local v19, "line":Ljava/lang/String;
    nop

    .line 366
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 365
    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v20

    .line 367
    .local v20, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 368
    const-string/jumbo v6, "syncdirection"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v10, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 367
    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v21

    .line 369
    .local v21, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v14, "_bufferdbid=?"

    .line 370
    .local v14, "selectUpdate":Ljava/lang/String;
    new-array v12, v4, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v1

    move-object v1, v12

    .line 371
    .local v1, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v12, Landroid/content/ContentValues;

    invoke-direct {v12}, Landroid/content/ContentValues;-><init>()V

    move-object v15, v12

    .line 372
    .local v15, "cv":Landroid/content/ContentValues;
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->lastModSeq:Ljava/lang/Long;

    const-string v13, "lastmodseq"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 373
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 374
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 373
    const-string/jumbo v13, "res_url"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->parentFolder:Ljava/net/URL;

    .line 376
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 375
    const-string/jumbo v13, "parentfolder"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    iget-object v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v13, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v13

    .line 378
    .local v13, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v12, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 379
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 380
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 379
    const-string/jumbo v4, "status"

    invoke-virtual {v15, v4, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 381
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v12, "ft_status"

    invoke-virtual {v15, v12, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 383
    :cond_1
    iget-object v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v4, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    move-object/from16 v22, v13

    .end local v13    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v22, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move v13, v4

    move-object v4, v14

    move-object v10, v15

    .end local v14    # "selectUpdate":Ljava/lang/String;
    .end local v15    # "cv":Landroid/content/ContentValues;
    .local v4, "selectUpdate":Ljava/lang/String;
    .local v10, "cv":Landroid/content/ContentValues;
    move-wide v14, v7

    move-object/from16 v16, v21

    move-object/from16 v17, v20

    move-object/from16 v18, v22

    invoke-virtual/range {v12 .. v18}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v12

    .line 385
    .local v12, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v13, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v13, :cond_2

    .line 386
    iget-object v13, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10, v6, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 387
    iget-object v6, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v10, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 389
    :cond_2
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v6, 0x1

    invoke-virtual {v0, v6, v10, v4, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 391
    iget-boolean v0, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v0, :cond_3

    .line 392
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    long-to-int v6, v2

    invoke-virtual {v0, v6, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    .line 394
    :cond_3
    const-wide/16 v13, 0x0

    cmp-long v0, v2, v13

    if-lez v0, :cond_4

    .line 395
    const/4 v6, 0x1

    const/4 v13, 0x0

    move-object/from16 v0, p0

    move-object v14, v1

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    move-object v1, v12

    move-wide v15, v2

    .end local v2    # "_id":J
    .local v15, "_id":J
    move-wide v2, v7

    move-object/from16 v17, v4

    .end local v4    # "selectUpdate":Ljava/lang/String;
    .local v17, "selectUpdate":Ljava/lang/String;
    move v4, v6

    move/from16 v6, p3

    move-wide/from16 v23, v7

    .end local v7    # "bufferDbId":J
    .local v23, "bufferDbId":J
    move-object/from16 v7, v19

    move-object v8, v13

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 398
    .end local v14    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v15    # "_id":J
    .end local v17    # "selectUpdate":Ljava/lang/String;
    .end local v23    # "bufferDbId":J
    .restart local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v2    # "_id":J
    .restart local v4    # "selectUpdate":Ljava/lang/String;
    .restart local v7    # "bufferDbId":J
    :cond_4
    move-object v14, v1

    move-wide v15, v2

    move-object/from16 v17, v4

    move-wide/from16 v23, v7

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v2    # "_id":J
    .end local v4    # "selectUpdate":Ljava/lang/String;
    .end local v7    # "bufferDbId":J
    .restart local v14    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v15    # "_id":J
    .restart local v17    # "selectUpdate":Ljava/lang/String;
    .restart local v23    # "bufferDbId":J
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    :goto_1
    return-void
.end method

.method public onNmsEventChangedObjRcsBufferDbAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Z)V
    .locals 25
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/ChangedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 404
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventChangedObjRcsBufferDbAvailableUsingImdnId()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 405
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    .line 406
    .local v7, "bufferDbId":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v2, v0

    .line 407
    .local v2, "_id":J
    const-string v0, "is_filetransfer"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    move v5, v4

    goto :goto_0

    .line 408
    :cond_0
    move v5, v1

    :goto_0
    nop

    .line 409
    .local v5, "isFt":Z
    const-string v0, "linenum"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v19

    .line 410
    .local v19, "line":Ljava/lang/String;
    nop

    .line 411
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 410
    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v20

    .line 412
    .local v20, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 413
    const-string/jumbo v6, "syncdirection"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v10, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 412
    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v21

    .line 414
    .local v21, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v14, "_bufferdbid=?"

    .line 415
    .local v14, "selectUpdate":Ljava/lang/String;
    new-array v12, v4, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v1

    move-object v1, v12

    .line 416
    .local v1, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v12, Landroid/content/ContentValues;

    invoke-direct {v12}, Landroid/content/ContentValues;-><init>()V

    move-object v15, v12

    .line 417
    .local v15, "cv":Landroid/content/ContentValues;
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->lastModSeq:Ljava/lang/Long;

    const-string v13, "lastmodseq"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 418
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->resourceURL:Ljava/net/URL;

    .line 419
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 418
    const-string/jumbo v13, "res_url"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->parentFolder:Ljava/net/URL;

    .line 421
    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 420
    const-string/jumbo v13, "parentfolder"

    invoke-virtual {v15, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    iget-object v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget-object v13, v11, Lcom/sec/internal/omanetapi/nms/data/ChangedObject;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getCloudActionPerFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v13

    .line 423
    .local v13, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    sget-object v12, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 424
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 425
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 424
    const-string/jumbo v4, "status"

    invoke-virtual {v15, v4, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 426
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v12, "ft_status"

    invoke-virtual {v15, v12, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 428
    :cond_1
    iget-object v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v4, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    move-object/from16 v22, v13

    .end local v13    # "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    .local v22, "cldAction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    move v13, v4

    move-object v4, v14

    move-object v10, v15

    .end local v14    # "selectUpdate":Ljava/lang/String;
    .end local v15    # "cv":Landroid/content/ContentValues;
    .local v4, "selectUpdate":Ljava/lang/String;
    .local v10, "cv":Landroid/content/ContentValues;
    move-wide v14, v7

    move-object/from16 v16, v21

    move-object/from16 v17, v20

    move-object/from16 v18, v22

    invoke-virtual/range {v12 .. v18}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v12

    .line 430
    .local v12, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v13, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v13, :cond_2

    .line 431
    iget-object v13, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10, v6, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 432
    iget-object v6, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v10, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 434
    :cond_2
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v6, 0x1

    invoke-virtual {v0, v6, v10, v4, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 436
    iget-boolean v0, v12, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v0, :cond_3

    .line 437
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    long-to-int v6, v2

    invoke-virtual {v0, v6, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    .line 439
    :cond_3
    const-wide/16 v13, 0x0

    cmp-long v0, v2, v13

    if-lez v0, :cond_4

    .line 440
    const/4 v6, 0x1

    const/4 v13, 0x0

    move-object/from16 v0, p0

    move-object v14, v1

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v14, "selectionArgsUpdate":[Ljava/lang/String;
    move-object v1, v12

    move-wide v15, v2

    .end local v2    # "_id":J
    .local v15, "_id":J
    move-wide v2, v7

    move-object/from16 v17, v4

    .end local v4    # "selectUpdate":Ljava/lang/String;
    .local v17, "selectUpdate":Ljava/lang/String;
    move v4, v6

    move/from16 v6, p3

    move-wide/from16 v23, v7

    .end local v7    # "bufferDbId":J
    .local v23, "bufferDbId":J
    move-object/from16 v7, v19

    move-object v8, v13

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 443
    .end local v14    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v15    # "_id":J
    .end local v17    # "selectUpdate":Ljava/lang/String;
    .end local v23    # "bufferDbId":J
    .restart local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v2    # "_id":J
    .restart local v4    # "selectUpdate":Ljava/lang/String;
    .restart local v7    # "bufferDbId":J
    :cond_4
    move-object v14, v1

    move-wide v15, v2

    move-object/from16 v17, v4

    move-wide/from16 v23, v7

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v2    # "_id":J
    .end local v4    # "selectUpdate":Ljava/lang/String;
    .end local v7    # "bufferDbId":J
    .restart local v14    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v15    # "_id":J
    .restart local v17    # "selectUpdate":Ljava/lang/String;
    .restart local v23    # "bufferDbId":J
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "Message app does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    :goto_1
    return-void
.end method

.method public onNmsEventDeletedObjBufferDbRcsAvailableUsingImdnId(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 23
    .param p1, "rcsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 449
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjBufferDbRcsAvailableUsingImdnId()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    nop

    .line 451
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 450
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    .line 452
    .local v7, "bufferDbId":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v2, v0

    .line 453
    .local v2, "_id":J
    const-string v0, "is_filetransfer"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    .line 454
    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v1

    .line 455
    .local v5, "isFt":Z
    :goto_0
    nop

    .line 456
    const-string v0, "linenum"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 455
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 457
    .local v18, "line":Ljava/lang/String;
    nop

    .line 458
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 457
    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 459
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 460
    const-string/jumbo v6, "syncdirection"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v10, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 459
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v20

    .line 461
    .local v20, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v15, "_bufferdbid=?"

    .line 462
    .local v15, "selectUpdate":Ljava/lang/String;
    new-array v11, v4, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v1

    move-object v1, v11

    .line 463
    .local v1, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v11

    .line 464
    .local v13, "cv":Landroid/content/ContentValues;
    move-object/from16 v14, p2

    iget-wide v11, v14, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->lastModSeq:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const-string v12, "lastmodseq"

    invoke-virtual {v13, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 465
    iget-object v11, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    sget-object v17, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v4, v13

    .end local v13    # "cv":Landroid/content/ContentValues;
    .local v4, "cv":Landroid/content/ContentValues;
    move-wide v13, v7

    move-object v10, v15

    .end local v15    # "selectUpdate":Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    move-object/from16 v15, v20

    move-object/from16 v16, v19

    invoke-virtual/range {v11 .. v17}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v11

    .line 467
    .local v11, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v12, :cond_1

    .line 468
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v4, v6, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 469
    iget-object v6, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 471
    :cond_1
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v6, 0x1

    invoke-virtual {v0, v6, v4, v10, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 473
    iget-boolean v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v0, :cond_2

    .line 474
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    long-to-int v6, v2

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteRCSMessageDb(I)I

    .line 477
    :cond_2
    const-wide/16 v12, 0x0

    cmp-long v0, v2, v12

    if-lez v0, :cond_3

    .line 478
    const/4 v6, 0x1

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move-object v13, v1

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v13, "selectionArgsUpdate":[Ljava/lang/String;
    move-object v1, v11

    move-wide v14, v2

    .end local v2    # "_id":J
    .local v14, "_id":J
    move-wide v2, v7

    move-object/from16 v16, v4

    .end local v4    # "cv":Landroid/content/ContentValues;
    .local v16, "cv":Landroid/content/ContentValues;
    move v4, v6

    move/from16 v6, p3

    move-wide/from16 v21, v7

    .end local v7    # "bufferDbId":J
    .local v21, "bufferDbId":J
    move-object/from16 v7, v18

    move-object v8, v12

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 481
    .end local v13    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v14    # "_id":J
    .end local v16    # "cv":Landroid/content/ContentValues;
    .end local v21    # "bufferDbId":J
    .restart local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v2    # "_id":J
    .restart local v4    # "cv":Landroid/content/ContentValues;
    .restart local v7    # "bufferDbId":J
    :cond_3
    move-object v13, v1

    move-wide v14, v2

    move-object/from16 v16, v4

    move-wide/from16 v21, v7

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v2    # "_id":J
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v7    # "bufferDbId":J
    .restart local v13    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v14    # "_id":J
    .restart local v16    # "cv":Landroid/content/ContentValues;
    .restart local v21    # "bufferDbId":J
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "framework DB does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    :goto_1
    return-void
.end method

.method public onNmsEventDeletedObjBufferDbRcsAvailableUsingUrl(Landroid/database/Cursor;Lcom/sec/internal/omanetapi/nms/data/DeletedObject;Z)V
    .locals 23
    .param p1, "rcsCs"    # Landroid/database/Cursor;
    .param p2, "objt"    # Lcom/sec/internal/omanetapi/nms/data/DeletedObject;
    .param p3, "mIsGoforwardSync"    # Z

    .line 487
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "onNmsEventDeletedObjBufferDbRcsAvailableUsingUrl()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    nop

    .line 489
    const-string v0, "_bufferdbid"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 488
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v7, v0

    .line 490
    .local v7, "bufferDbId":J
    const-string v0, "_id"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v2, v0

    .line 491
    .local v2, "_id":J
    const-string v0, "is_filetransfer"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    .line 492
    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v1

    .line 493
    .local v5, "isFt":Z
    :goto_0
    nop

    .line 494
    const-string v0, "linenum"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 493
    invoke-interface {v10, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    .line 495
    .local v18, "line":Ljava/lang/String;
    nop

    .line 496
    const-string/jumbo v0, "syncaction"

    invoke-interface {v10, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 495
    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v19

    .line 497
    .local v19, "action":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;
    nop

    .line 498
    const-string/jumbo v6, "syncdirection"

    invoke-interface {v10, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v10, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 497
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v20

    .line 499
    .local v20, "direction":Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;
    const-string v15, "_bufferdbid=?"

    .line 500
    .local v15, "selectUpdate":Ljava/lang/String;
    new-array v11, v4, [Ljava/lang/String;

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v1

    move-object v1, v11

    .line 501
    .local v1, "selectionArgsUpdate":[Ljava/lang/String;
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    move-object v13, v11

    .line 502
    .local v13, "cv":Landroid/content/ContentValues;
    move-object/from16 v14, p2

    iget-wide v11, v14, Lcom/sec/internal/omanetapi/nms/data/DeletedObject;->lastModSeq:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    const-string v12, "lastmodseq"

    invoke-virtual {v13, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 503
    iget-object v11, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v12, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    sget-object v17, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v4, v13

    .end local v13    # "cv":Landroid/content/ContentValues;
    .local v4, "cv":Landroid/content/ContentValues;
    move-wide v13, v7

    move-object v10, v15

    .end local v15    # "selectUpdate":Ljava/lang/String;
    .local v10, "selectUpdate":Ljava/lang/String;
    move-object/from16 v15, v20

    move-object/from16 v16, v19

    invoke-virtual/range {v11 .. v17}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForCldOperation(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v11

    .line 505
    .local v11, "flagSet":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v12, :cond_1

    .line 506
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v4, v6, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 507
    iget-object v6, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 509
    :cond_1
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v6, 0x1

    invoke-virtual {v0, v6, v4, v10, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 511
    iget-boolean v0, v11, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v0, :cond_2

    .line 512
    iget-object v0, v9, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    long-to-int v6, v2

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteRCSMessageDb(I)I

    .line 515
    :cond_2
    const-wide/16 v12, 0x0

    cmp-long v0, v2, v12

    if-lez v0, :cond_3

    .line 516
    const/4 v6, 0x1

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move-object v13, v1

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .local v13, "selectionArgsUpdate":[Ljava/lang/String;
    move-object v1, v11

    move-wide v14, v2

    .end local v2    # "_id":J
    .local v14, "_id":J
    move-wide v2, v7

    move-object/from16 v16, v4

    .end local v4    # "cv":Landroid/content/ContentValues;
    .local v16, "cv":Landroid/content/ContentValues;
    move v4, v6

    move/from16 v6, p3

    move-wide/from16 v21, v7

    .end local v7    # "bufferDbId":J
    .local v21, "bufferDbId":J
    move-object/from16 v7, v18

    move-object v8, v12

    invoke-virtual/range {v0 .. v8}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    goto :goto_1

    .line 519
    .end local v13    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v14    # "_id":J
    .end local v16    # "cv":Landroid/content/ContentValues;
    .end local v21    # "bufferDbId":J
    .restart local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v2    # "_id":J
    .restart local v4    # "cv":Landroid/content/ContentValues;
    .restart local v7    # "bufferDbId":J
    :cond_3
    move-object v13, v1

    move-wide v14, v2

    move-object/from16 v16, v4

    move-wide/from16 v21, v7

    .end local v1    # "selectionArgsUpdate":[Ljava/lang/String;
    .end local v2    # "_id":J
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v7    # "bufferDbId":J
    .restart local v13    # "selectionArgsUpdate":[Ljava/lang/String;
    .restart local v14    # "_id":J
    .restart local v16    # "cv":Landroid/content/ContentValues;
    .restart local v21    # "bufferDbId":J
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v1, "framework DB does not have such record yet"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    :goto_1
    return-void
.end method

.method public onNotificationGSOReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 5
    .param p1, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1639
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotificationGSOReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1640
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 1641
    .local v0, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v1, :cond_1

    .line 1642
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 1643
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v2, v2, v1

    .line 1644
    .local v2, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    if-eqz v3, :cond_0

    .line 1645
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onNotificationGSOReceived: changed Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1647
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    invoke-direct {p0, v3, v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleCloudNotifyGsoObject(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    .line 1642
    .end local v2    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1651
    .end local v1    # "i":I
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onNotificationGSOReceived: download list size "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1652
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 1653
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1655
    :cond_2
    return-void
.end method

.method public onNotificationReceived(Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V
    .locals 5
    .param p1, "notification"    # Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;

    .line 1618
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onNotificationReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1619
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 1620
    .local v0, "downloadlist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v1, v1, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    if-eqz v1, :cond_2

    .line 1621
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 1622
    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;->mNmsEventList:Lcom/sec/internal/omanetapi/nms/data/NmsEventList;

    iget-object v2, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEventList;->nmsEvent:[Lcom/sec/internal/omanetapi/nms/data/NmsEvent;

    aget-object v2, v2, v1

    .line 1623
    .local v2, "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    if-eqz v3, :cond_0

    .line 1624
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: changed Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1625
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->changedObject:Lcom/sec/internal/omanetapi/nms/data/ChangedObject;

    invoke-direct {p0, v3, v0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleCloudNotifyChangedObj(Lcom/sec/internal/omanetapi/nms/data/ChangedObject;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Lcom/sec/internal/ims/cmstore/params/ParamNmsNotificationList;)V

    .line 1627
    :cond_0
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    if-eqz v3, :cond_1

    .line 1628
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string v4, "onCloudNotificationReceived: deleted Object"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1629
    iget-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/NmsEvent;->deletedObject:Lcom/sec/internal/omanetapi/nms/data/DeletedObject;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleCloudNotifyDeletedObj(Lcom/sec/internal/omanetapi/nms/data/DeletedObject;)V

    .line 1621
    .end local v2    # "event":Lcom/sec/internal/omanetapi/nms/data/NmsEvent;
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1633
    .end local v1    # "i":I
    :cond_2
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 1634
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v1, v0}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceNormalSyncDownload(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1636
    :cond_3
    return-void
.end method

.method public onRcsAllPayloadsDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 35
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 944
    move-object/from16 v15, p0

    const-string/jumbo v1, "text/plain"

    const-string v2, ""

    const-string v3, "file_name"

    const-string v4, ";"

    const-string v5, "content_type"

    const-string v14, "onRcsAllPayloadsDownloaded: close InputStream exception "

    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "onRcsAllPayloadsDownloaded: "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p1

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 945
    const/4 v6, 0x0

    .line 946
    .local v6, "isInlineText":Z
    const/4 v7, 0x0

    .line 947
    .local v7, "inputStream":Ljava/io/InputStream;
    :try_start_0
    iget-object v8, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 948
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v10

    iget v10, v10, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v11

    iget-wide v11, v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 947
    invoke-virtual {v8, v10, v11, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    move-object v11, v8

    .line 949
    .local v11, "csRcs":Landroid/database/Cursor;
    if-eqz v11, :cond_1c

    :try_start_1
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_1b

    .line 950
    const-string v8, "_bufferdbid"

    .line 951
    invoke-interface {v11, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 950
    invoke-interface {v11, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    move/from16 v18, v8

    .line 952
    .local v18, "bufferDbId":I
    const-string v8, "_id"

    invoke-interface {v11, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v11, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    move v10, v8

    .line 953
    .local v10, "_id":I
    const-string v8, "linenum"

    .line 954
    invoke-interface {v11, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 953
    invoke-interface {v11, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 955
    .local v8, "line":Ljava/lang/String;
    const-string v16, "_bufferdbid= ?"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    move-object/from16 v19, v16

    .line 956
    .local v19, "selection":Ljava/lang/String;
    const/4 v12, 0x1

    move/from16 v17, v6

    .end local v6    # "isInlineText":Z
    .local v17, "isInlineText":Z
    :try_start_2
    new-array v6, v12, [Ljava/lang/String;

    invoke-static/range {v18 .. v18}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v20

    const/4 v12, 0x0

    aput-object v20, v6, v12

    .line 957
    .local v6, "selectionArgs":[Ljava/lang/String;
    invoke-interface {v11, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v11, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 958
    .local v12, "filename":Ljava/lang/String;
    move-object/from16 v22, v12

    .end local v12    # "filename":Ljava/lang/String;
    .local v22, "filename":Ljava/lang/String;
    const-string/jumbo v12, "thumbnail_path"

    .line 959
    invoke-interface {v11, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 958
    invoke-interface {v11, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v23, v12

    .line 960
    .local v23, "thumbnail":Ljava/lang/String;
    nop

    .line 961
    invoke-interface {v11, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 960
    invoke-interface {v11, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 962
    .local v12, "contentType":Ljava/lang/String;
    const/16 v24, 0x0

    .line 963
    .local v24, "filepath":Ljava/lang/String;
    move-object/from16 v25, v2

    .line 964
    .local v25, "inlineText":Ljava/lang/String;
    const-wide/16 v26, 0x0

    .line 965
    .local v26, "fileSize":J
    new-instance v28, Landroid/content/ContentValues;

    invoke-direct/range {v28 .. v28}, Landroid/content/ContentValues;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    move-object/from16 v29, v28

    .line 967
    .local v29, "cv":Landroid/content/ContentValues;
    :try_start_3
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v28

    invoke-interface/range {v28 .. v28}, Ljava/util/List;->size()I

    move-result v13
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3b
    .catch Ljavax/mail/MessagingException; {:try_start_3 .. :try_end_3} :catch_3a
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_39
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v28, v3

    const-string v3, "generated file path: "

    move-object/from16 v30, v8

    const/4 v8, 0x1

    .end local v8    # "line":Ljava/lang/String;
    .local v30, "line":Ljava/lang/String;
    if-le v13, v8, :cond_1

    .line 968
    :try_start_4
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "multipart payloads, size: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v4, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    const-string v4, "multipart/related"
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_b
    .catch Ljavax/mail/MessagingException; {:try_start_4 .. :try_end_4} :catch_a
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_9
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v13, v29

    .end local v29    # "cv":Landroid/content/ContentValues;
    .local v13, "cv":Landroid/content/ContentValues;
    :try_start_5
    invoke-virtual {v13, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 970
    new-instance v4, Ljavax/mail/internet/MimeMultipart;

    invoke-direct {v4}, Ljavax/mail/internet/MimeMultipart;-><init>()V

    .line 971
    .local v4, "mimepart":Ljavax/mail/internet/MimeMultipart;
    const/4 v8, 0x0

    move v9, v8

    .local v9, "i":I
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v9, v8, :cond_0

    .line 972
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v4, v8}, Ljavax/mail/internet/MimeMultipart;->addBodyPart(Ljavax/mail/BodyPart;)V

    .line 973
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getSize()I

    move-result v8
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_8
    .catch Ljavax/mail/MessagingException; {:try_start_5 .. :try_end_5} :catch_7
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_6
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    move-object/from16 v29, v5

    move-object/from16 v31, v6

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .local v31, "selectionArgs":[Ljava/lang/String;
    int-to-long v5, v8

    add-long v26, v26, v5

    .line 971
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v5, v29

    move-object/from16 v6, v31

    goto :goto_0

    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    :cond_0
    move-object/from16 v29, v5

    move-object/from16 v31, v6

    .line 975
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v9    # "i":I
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :try_start_6
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_14
    .catch Ljavax/mail/MessagingException; {:try_start_6 .. :try_end_6} :catch_13
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_12
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 976
    .end local v22    # "filename":Ljava/lang/String;
    .local v2, "filename":Ljava/lang/String;
    :try_start_7
    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-static {v5, v2, v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5
    .catch Ljavax/mail/MessagingException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 977
    .end local v24    # "filepath":Ljava/lang/String;
    .local v5, "filepath":Ljava/lang/String;
    :try_start_8
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    invoke-static {v4, v5}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveMimeBodyToPath(Ljavax/mail/internet/MimeMultipart;Ljava/lang/String;)J
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljavax/mail/MessagingException; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 979
    move-object v4, v2

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    .end local v4    # "mimepart":Ljavax/mail/internet/MimeMultipart;
    goto/16 :goto_f

    .line 1071
    :catch_0
    move-exception v0

    move-object v4, v2

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_1
    move-exception v0

    move-object v4, v2

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_2
    move-exception v0

    move-object v4, v2

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v5    # "filepath":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    :catch_3
    move-exception v0

    move-object v4, v2

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_4
    move-exception v0

    move-object v4, v2

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_5
    move-exception v0

    move-object v4, v2

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v2    # "filename":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v31, v6

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_c

    .line 1068
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object/from16 v31, v6

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_d

    .line 1065
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    :catch_8
    move-exception v0

    move-object/from16 v31, v6

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_e

    .line 1071
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v29    # "cv":Landroid/content/ContentValues;
    :catch_9
    move-exception v0

    move-object/from16 v31, v6

    move-object/from16 v13, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v29    # "cv":Landroid/content/ContentValues;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_c

    .line 1068
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v29    # "cv":Landroid/content/ContentValues;
    :catch_a
    move-exception v0

    move-object/from16 v31, v6

    move-object/from16 v13, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v29    # "cv":Landroid/content/ContentValues;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_d

    .line 1065
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v29    # "cv":Landroid/content/ContentValues;
    :catch_b
    move-exception v0

    move-object/from16 v31, v6

    move-object/from16 v13, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v29    # "cv":Landroid/content/ContentValues;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    goto/16 :goto_e

    .line 979
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v29    # "cv":Landroid/content/ContentValues;
    :cond_1
    move-object/from16 v31, v6

    move-object/from16 v13, v29

    move-object/from16 v29, v5

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v29    # "cv":Landroid/content/ContentValues;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :try_start_9
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v5, 0x1

    if-ne v2, v5, :cond_14

    .line 980
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "single payloads"

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 981
    const/4 v2, 0x0

    .line 982
    .local v2, "i":I
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/mail/BodyPart;

    invoke-virtual {v5}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_38
    .catch Ljavax/mail/MessagingException; {:try_start_9 .. :try_end_9} :catch_37
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_36
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v5, :cond_2

    .line 985
    :try_start_a
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/mail/BodyPart;

    .line 986
    invoke-virtual {v5}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 985
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_14
    .catch Ljavax/mail/MessagingException; {:try_start_a .. :try_end_a} :catch_13
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_a} :catch_12
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 987
    const/4 v6, 0x1

    .line 988
    .end local v17    # "isInlineText":Z
    .local v6, "isInlineText":Z
    :try_start_b
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/mail/BodyPart;

    invoke-virtual {v3}, Ljavax/mail/BodyPart;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object v7, v3

    .line 989
    invoke-static {v7}, Lcom/sec/internal/ims/cmstore/utils/Util;->convertStreamToString(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_11
    .catch Ljavax/mail/MessagingException; {:try_start_b .. :try_end_b} :catch_10
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_b} :catch_f
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 990
    .end local v25    # "inlineText":Ljava/lang/String;
    .local v3, "inlineText":Ljava/lang/String;
    :try_start_c
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "converted inlineTxt: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_e
    .catch Ljavax/mail/MessagingException; {:try_start_c .. :try_end_c} :catch_d
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move-object/from16 v25, v3

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_f

    .line 1071
    .end local v2    # "i":I
    :catch_c
    move-exception v0

    move-object v2, v0

    move-object/from16 v25, v3

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_d
    move-exception v0

    move-object v2, v0

    move-object/from16 v25, v3

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_e
    move-exception v0

    move-object v2, v0

    move-object/from16 v25, v3

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 947
    .end local v3    # "inlineText":Ljava/lang/String;
    .end local v10    # "_id":I
    .end local v12    # "contentType":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferDbId":I
    .end local v19    # "selection":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v24    # "filepath":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v1, v0

    move-object/from16 v34, v11

    move-object v2, v14

    goto/16 :goto_17

    .line 1071
    .restart local v10    # "_id":I
    .restart local v12    # "contentType":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "bufferDbId":I
    .restart local v19    # "selection":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    .restart local v23    # "thumbnail":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    .restart local v25    # "inlineText":Ljava/lang/String;
    .restart local v26    # "fileSize":J
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :catch_f
    move-exception v0

    move-object v2, v0

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_10
    move-exception v0

    move-object v2, v0

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_11
    move-exception v0

    move-object v2, v0

    move/from16 v17, v6

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v6    # "isInlineText":Z
    .restart local v17    # "isInlineText":Z
    :catch_12
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_13
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_14
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 991
    .restart local v2    # "i":I
    :cond_2
    :try_start_d
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_38
    .catch Ljavax/mail/MessagingException; {:try_start_d .. :try_end_d} :catch_37
    .catch Ljava/lang/NullPointerException; {:try_start_d .. :try_end_d} :catch_36
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    const-string v6, "onRcsAllPayloadsDownloaded: no file name"

    if-nez v5, :cond_7

    :try_start_e
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/mail/BodyPart;

    .line 992
    invoke-virtual {v5}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 993
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    .line 994
    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 993
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 995
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/mail/BodyPart;

    invoke-virtual {v4}, Ljavax/mail/BodyPart;->getFileName()Ljava/lang/String;

    move-result-object v4
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_14
    .catch Ljavax/mail/MessagingException; {:try_start_e .. :try_end_e} :catch_13
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_e} :catch_12
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 996
    .end local v22    # "filename":Ljava/lang/String;
    .local v4, "filename":Ljava/lang/String;
    :try_start_f
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 997
    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 998
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    .line 997
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    .line 1000
    :cond_3
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1001
    nop

    .line 1002
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljavax/mail/BodyPart;

    invoke-virtual {v5}, Ljavax/mail/BodyPart;->getDisposition()Ljava/lang/String;

    move-result-object v5

    .line 1001
    invoke-static {v5}, Lcom/sec/internal/ims/cmstore/utils/Util;->getFileNamefromContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v4, v5

    .line 1004
    :cond_4
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 1005
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_1b
    .catch Ljavax/mail/MessagingException; {:try_start_f .. :try_end_f} :catch_1a
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_f} :catch_19
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 1127
    const/4 v1, 0x0

    :try_start_10
    invoke-static {v1, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 1130
    if-eqz v7, :cond_5

    .line 1131
    :try_start_11
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_15

    goto :goto_1

    .line 1133
    :catch_15
    move-exception v0

    move-object v1, v0

    .line 1134
    .local v1, "e":Ljava/io/IOException;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    .line 1136
    .end local v1    # "e":Ljava/io/IOException;
    :cond_5
    :goto_1
    nop

    .line 1006
    :goto_2
    return-void

    .line 1129
    .end local v2    # "i":I
    .end local v4    # "filename":Ljava/lang/String;
    .end local v10    # "_id":I
    .end local v11    # "csRcs":Landroid/database/Cursor;
    .end local v12    # "contentType":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferDbId":I
    .end local v19    # "selection":Ljava/lang/String;
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v24    # "filepath":Ljava/lang/String;
    .end local v25    # "inlineText":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v1, v0

    move-object v2, v14

    goto/16 :goto_1d

    .line 1008
    .restart local v2    # "i":I
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v10    # "_id":I
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v12    # "contentType":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "bufferDbId":I
    .restart local v19    # "selection":Ljava/lang/String;
    .restart local v23    # "thumbnail":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    .restart local v25    # "inlineText":Ljava/lang/String;
    .restart local v26    # "fileSize":J
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :cond_6
    :try_start_12
    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-static {v5, v4, v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_1b
    .catch Ljavax/mail/MessagingException; {:try_start_12 .. :try_end_12} :catch_1a
    .catch Ljava/lang/NullPointerException; {:try_start_12 .. :try_end_12} :catch_19
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    .line 1009
    .end local v24    # "filepath":Ljava/lang/String;
    .restart local v5    # "filepath":Ljava/lang/String;
    :try_start_13
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1010
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/mail/BodyPart;

    invoke-virtual {v3}, Ljavax/mail/BodyPart;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object v7, v3

    .line 1011
    invoke-static {v7, v5}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveInputStreamtoPath(Ljava/io/InputStream;Ljava/lang/String;)J

    move-result-wide v8
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_18
    .catch Ljavax/mail/MessagingException; {:try_start_13 .. :try_end_13} :catch_17
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_13} :catch_16
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    move-wide/from16 v26, v8

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_f

    .line 1071
    .end local v2    # "i":I
    :catch_16
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_17
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_18
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v5

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v5    # "filepath":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    :catch_19
    move-exception v0

    move-object v2, v0

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_1a
    move-exception v0

    move-object v2, v0

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_1b
    move-exception v0

    move-object v2, v0

    move-object/from16 v5, v29

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1012
    .end local v4    # "filename":Ljava/lang/String;
    .restart local v2    # "i":I
    .restart local v22    # "filename":Ljava/lang/String;
    :cond_7
    :try_start_14
    iget-object v5, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 1013
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    .line 1012
    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->isContentTypeDefined(Ljava/lang/String;)Z

    move-result v5
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_38
    .catch Ljavax/mail/MessagingException; {:try_start_14 .. :try_end_14} :catch_37
    .catch Ljava/lang/NullPointerException; {:try_start_14 .. :try_end_14} :catch_36
    .catchall {:try_start_14 .. :try_end_14} :catchall_2

    if-eqz v5, :cond_c

    .line 1014
    :try_start_15
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    .line 1015
    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1014
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1016
    nop

    .line 1017
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/mail/BodyPart;

    invoke-virtual {v4}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v4
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_15} :catch_28
    .catch Ljavax/mail/MessagingException; {:try_start_15 .. :try_end_15} :catch_27
    .catch Ljava/lang/NullPointerException; {:try_start_15 .. :try_end_15} :catch_26
    .catchall {:try_start_15 .. :try_end_15} :catchall_2

    .line 1016
    move-object/from16 v5, v29

    :try_start_16
    invoke-virtual {v13, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1018
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/mail/BodyPart;

    invoke-virtual {v4}, Ljavax/mail/BodyPart;->getFileName()Ljava/lang/String;

    move-result-object v4
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_25
    .catch Ljavax/mail/MessagingException; {:try_start_16 .. :try_end_16} :catch_24
    .catch Ljava/lang/NullPointerException; {:try_start_16 .. :try_end_16} :catch_23
    .catchall {:try_start_16 .. :try_end_16} :catchall_2

    .line 1019
    .end local v22    # "filename":Ljava/lang/String;
    .restart local v4    # "filename":Ljava/lang/String;
    :try_start_17
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 1020
    iget-object v8, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 1021
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljavax/mail/BodyPart;

    invoke-virtual {v9}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v9

    .line 1020
    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v4, v8

    .line 1023
    :cond_8
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 1024
    nop

    .line 1025
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getDisposition()Ljava/lang/String;

    move-result-object v8

    .line 1024
    invoke-static {v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->getFileNamefromContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v4, v8

    .line 1027
    :cond_9
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_b

    .line 1028
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_17} :catch_22
    .catch Ljavax/mail/MessagingException; {:try_start_17 .. :try_end_17} :catch_21
    .catch Ljava/lang/NullPointerException; {:try_start_17 .. :try_end_17} :catch_20
    .catchall {:try_start_17 .. :try_end_17} :catchall_2

    .line 1127
    const/4 v1, 0x0

    :try_start_18
    invoke-static {v1, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    .line 1130
    if-eqz v7, :cond_a

    .line 1131
    :try_start_19
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_19} :catch_1c

    goto :goto_3

    .line 1133
    :catch_1c
    move-exception v0

    move-object v1, v0

    .line 1134
    .restart local v1    # "e":Ljava/io/IOException;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_4

    .line 1136
    .end local v1    # "e":Ljava/io/IOException;
    :cond_a
    :goto_3
    nop

    .line 1029
    :goto_4
    return-void

    .line 1031
    :cond_b
    :try_start_1a
    iget-object v6, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v8, 0x0

    invoke-static {v6, v4, v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_22
    .catch Ljavax/mail/MessagingException; {:try_start_1a .. :try_end_1a} :catch_21
    .catch Ljava/lang/NullPointerException; {:try_start_1a .. :try_end_1a} :catch_20
    .catchall {:try_start_1a .. :try_end_1a} :catchall_2

    .line 1032
    .end local v24    # "filepath":Ljava/lang/String;
    .local v6, "filepath":Ljava/lang/String;
    :try_start_1b
    sget-object v8, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1033
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/mail/BodyPart;

    invoke-virtual {v3}, Ljavax/mail/BodyPart;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object v7, v3

    .line 1034
    invoke-static {v7, v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveInputStreamtoPath(Ljava/io/InputStream;Ljava/lang/String;)J

    move-result-wide v8
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1b} :catch_1f
    .catch Ljavax/mail/MessagingException; {:try_start_1b .. :try_end_1b} :catch_1e
    .catch Ljava/lang/NullPointerException; {:try_start_1b .. :try_end_1b} :catch_1d
    .catchall {:try_start_1b .. :try_end_1b} :catchall_2

    move-wide/from16 v26, v8

    move-object/from16 v24, v6

    move-object/from16 v29, v12

    goto/16 :goto_f

    .line 1071
    .end local v2    # "i":I
    :catch_1d
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v6

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_1e
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v6

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_1f
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v6

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v6    # "filepath":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    :catch_20
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_c

    .line 1068
    :catch_21
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_d

    .line 1065
    :catch_22
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    goto/16 :goto_e

    .line 1071
    .end local v4    # "filename":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    :catch_23
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_c

    .line 1068
    :catch_24
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_d

    .line 1065
    :catch_25
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_e

    .line 1071
    :catch_26
    move-exception v0

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_c

    .line 1068
    :catch_27
    move-exception v0

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_d

    .line 1065
    :catch_28
    move-exception v0

    move-object/from16 v5, v29

    move-object v2, v0

    move-object/from16 v29, v12

    move-object/from16 v4, v22

    goto/16 :goto_e

    .line 1035
    .restart local v2    # "i":I
    :cond_c
    move-object/from16 v5, v29

    :try_start_1c
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_12

    .line 1036
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_11

    iget-object v8, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_35
    .catch Ljavax/mail/MessagingException; {:try_start_1c .. :try_end_1c} :catch_34
    .catch Ljava/lang/NullPointerException; {:try_start_1c .. :try_end_1c} :catch_33
    .catchall {:try_start_1c .. :try_end_1c} :catchall_2

    .line 1037
    move-object/from16 v29, v12

    .end local v12    # "contentType":Ljava/lang/String;
    .local v29, "contentType":Ljava/lang/String;
    :try_start_1d
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljavax/mail/BodyPart;

    .line 1038
    invoke-virtual {v12}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    const/16 v20, 0x0

    aget-object v12, v12, v20

    .line 1037
    invoke-virtual {v8, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->isContentTypeDefined(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_13

    .line 1039
    sget-object v8, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljavax/mail/BodyPart;

    .line 1040
    invoke-virtual {v9}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    const/16 v20, 0x0

    aget-object v9, v9, v20

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1039
    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1041
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    .line 1042
    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v8, 0x0

    aget-object v4, v4, v8

    .line 1041
    invoke-virtual {v13, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1043
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/mail/BodyPart;

    invoke-virtual {v4}, Ljavax/mail/BodyPart;->getFileName()Ljava/lang/String;

    move-result-object v4
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_1d} :catch_32
    .catch Ljavax/mail/MessagingException; {:try_start_1d .. :try_end_1d} :catch_31
    .catch Ljava/lang/NullPointerException; {:try_start_1d .. :try_end_1d} :catch_30
    .catchall {:try_start_1d .. :try_end_1d} :catchall_2

    move-object v12, v4

    .line 1044
    .end local v22    # "filename":Ljava/lang/String;
    .local v12, "filename":Ljava/lang/String;
    :try_start_1e
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1045
    iget-object v4, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 1046
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljavax/mail/BodyPart;

    invoke-virtual {v8}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v8

    .line 1045
    invoke-virtual {v4, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .line 1048
    :cond_d
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 1049
    nop

    .line 1050
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljavax/mail/BodyPart;

    invoke-virtual {v4}, Ljavax/mail/BodyPart;->getDisposition()Ljava/lang/String;

    move-result-object v4

    .line 1049
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/utils/Util;->getFileNamefromContentType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v12, v4

    .line 1052
    :cond_e
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 1053
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_2f
    .catch Ljavax/mail/MessagingException; {:try_start_1e .. :try_end_1e} :catch_2e
    .catch Ljava/lang/NullPointerException; {:try_start_1e .. :try_end_1e} :catch_2d
    .catchall {:try_start_1e .. :try_end_1e} :catchall_2

    .line 1127
    const/4 v1, 0x0

    :try_start_1f
    invoke-static {v1, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_1

    .line 1130
    if-eqz v7, :cond_f

    .line 1131
    :try_start_20
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_20} :catch_29

    goto :goto_5

    .line 1133
    :catch_29
    move-exception v0

    move-object v1, v0

    .line 1134
    .restart local v1    # "e":Ljava/io/IOException;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    .line 1136
    .end local v1    # "e":Ljava/io/IOException;
    :cond_f
    :goto_5
    nop

    .line 1054
    :goto_6
    return-void

    .line 1056
    :cond_10
    :try_start_21
    iget-object v4, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-static {v4, v12, v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_21} :catch_2f
    .catch Ljavax/mail/MessagingException; {:try_start_21 .. :try_end_21} :catch_2e
    .catch Ljava/lang/NullPointerException; {:try_start_21 .. :try_end_21} :catch_2d
    .catchall {:try_start_21 .. :try_end_21} :catchall_2

    .line 1057
    .end local v24    # "filepath":Ljava/lang/String;
    .local v4, "filepath":Ljava/lang/String;
    :try_start_22
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1058
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljavax/mail/BodyPart;

    invoke-virtual {v3}, Ljavax/mail/BodyPart;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    move-object v7, v3

    .line 1059
    invoke-static {v7, v4}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveInputStreamtoPath(Ljava/io/InputStream;Ljava/lang/String;)J

    move-result-wide v8
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_22} :catch_2c
    .catch Ljavax/mail/MessagingException; {:try_start_22 .. :try_end_22} :catch_2b
    .catch Ljava/lang/NullPointerException; {:try_start_22 .. :try_end_22} :catch_2a
    .catchall {:try_start_22 .. :try_end_22} :catchall_2

    move-wide/from16 v26, v8

    move-object/from16 v24, v4

    move-object v4, v12

    goto/16 :goto_f

    .line 1071
    .end local v2    # "i":I
    :catch_2a
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v4

    move-object v4, v12

    goto/16 :goto_c

    .line 1068
    :catch_2b
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v4

    move-object v4, v12

    goto/16 :goto_d

    .line 1065
    :catch_2c
    move-exception v0

    move-object v2, v0

    move-object/from16 v24, v4

    move-object v4, v12

    goto/16 :goto_e

    .line 1071
    .end local v4    # "filepath":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    :catch_2d
    move-exception v0

    move-object v2, v0

    move-object v4, v12

    goto/16 :goto_c

    .line 1068
    :catch_2e
    move-exception v0

    move-object v2, v0

    move-object v4, v12

    goto/16 :goto_d

    .line 1065
    :catch_2f
    move-exception v0

    move-object v2, v0

    move-object v4, v12

    goto/16 :goto_e

    .line 1036
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v2    # "i":I
    .local v12, "contentType":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    :cond_11
    move-object/from16 v29, v12

    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    goto :goto_7

    .line 1035
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    :cond_12
    move-object/from16 v29, v12

    .line 1061
    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    :cond_13
    :goto_7
    :try_start_23
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onRcsAllPayloadsDownloaded invalid file type for RCS: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1062
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getAllPayloads()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljavax/mail/BodyPart;

    invoke-virtual {v6}, Ljavax/mail/BodyPart;->getContentType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1061
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_23} :catch_32
    .catch Ljavax/mail/MessagingException; {:try_start_23 .. :try_end_23} :catch_31
    .catch Ljava/lang/NullPointerException; {:try_start_23 .. :try_end_23} :catch_30
    .catchall {:try_start_23 .. :try_end_23} :catchall_2

    goto :goto_8

    .line 1071
    .end local v2    # "i":I
    :catch_30
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    goto/16 :goto_c

    .line 1068
    :catch_31
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    goto/16 :goto_d

    .line 1065
    :catch_32
    move-exception v0

    move-object v2, v0

    move-object/from16 v4, v22

    goto/16 :goto_e

    .line 1071
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    :catch_33
    move-exception v0

    goto :goto_9

    .line 1068
    :catch_34
    move-exception v0

    goto :goto_a

    .line 1065
    :catch_35
    move-exception v0

    goto :goto_b

    .line 979
    :cond_14
    move-object/from16 v5, v29

    move-object/from16 v29, v12

    .line 1074
    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    :goto_8
    move-object/from16 v4, v22

    goto/16 :goto_f

    .line 1071
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    :catch_36
    move-exception v0

    move-object/from16 v5, v29

    :goto_9
    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    goto :goto_c

    .line 1068
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    :catch_37
    move-exception v0

    move-object/from16 v5, v29

    :goto_a
    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    goto :goto_d

    .line 1065
    .end local v29    # "contentType":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    :catch_38
    move-exception v0

    move-object/from16 v5, v29

    :goto_b
    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .end local v12    # "contentType":Ljava/lang/String;
    .restart local v29    # "contentType":Ljava/lang/String;
    goto :goto_e

    .line 947
    .end local v10    # "_id":I
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferDbId":I
    .end local v19    # "selection":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v24    # "filepath":Ljava/lang/String;
    .end local v25    # "inlineText":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v29    # "contentType":Ljava/lang/String;
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object/from16 v34, v11

    move-object v2, v14

    move/from16 v6, v17

    goto/16 :goto_17

    .line 1071
    .local v6, "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v10    # "_id":I
    .restart local v12    # "contentType":Ljava/lang/String;
    .restart local v18    # "bufferDbId":I
    .restart local v19    # "selection":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    .restart local v23    # "thumbnail":Ljava/lang/String;
    .restart local v24    # "filepath":Ljava/lang/String;
    .restart local v25    # "inlineText":Ljava/lang/String;
    .restart local v26    # "fileSize":J
    .local v29, "cv":Landroid/content/ContentValues;
    :catch_39
    move-exception v0

    move-object/from16 v28, v3

    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v13, v29

    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .line 1072
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v12    # "contentType":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .local v2, "e":Ljava/lang/NullPointerException;
    .local v4, "filename":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .local v29, "contentType":Ljava/lang/String;
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :goto_c
    const/16 v24, 0x0

    .line 1073
    :try_start_24
    invoke-virtual {v2}, Ljava/lang/NullPointerException;->printStackTrace()V

    move-object v8, v4

    move/from16 v22, v17

    move-object/from16 v12, v24

    move-object/from16 v9, v25

    move-object/from16 v24, v7

    goto :goto_10

    .line 1068
    .end local v2    # "e":Ljava/lang/NullPointerException;
    .end local v4    # "filename":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    .local v29, "cv":Landroid/content/ContentValues;
    :catch_3a
    move-exception v0

    move-object/from16 v28, v3

    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v13, v29

    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .line 1069
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v12    # "contentType":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .local v2, "e":Ljavax/mail/MessagingException;
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .local v29, "contentType":Ljava/lang/String;
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :goto_d
    const/16 v24, 0x0

    .line 1070
    invoke-virtual {v2}, Ljavax/mail/MessagingException;->printStackTrace()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_2

    .end local v2    # "e":Ljavax/mail/MessagingException;
    goto :goto_f

    .line 1065
    .end local v4    # "filename":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v12    # "contentType":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    .local v29, "cv":Landroid/content/ContentValues;
    :catch_3b
    move-exception v0

    move-object/from16 v28, v3

    move-object/from16 v31, v6

    move-object/from16 v30, v8

    move-object/from16 v13, v29

    move-object/from16 v29, v12

    move-object v2, v0

    move-object/from16 v4, v22

    .line 1066
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v12    # "contentType":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .local v2, "e":Ljava/io/IOException;
    .restart local v4    # "filename":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .local v29, "contentType":Ljava/lang/String;
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :goto_e
    const/16 v24, 0x0

    .line 1067
    :try_start_25
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_7

    .line 1074
    .end local v2    # "e":Ljava/io/IOException;
    :goto_f
    move-object v8, v4

    move/from16 v22, v17

    move-object/from16 v12, v24

    move-object/from16 v9, v25

    move-object/from16 v24, v7

    .line 1075
    .end local v4    # "filename":Ljava/lang/String;
    .end local v7    # "inputStream":Ljava/io/InputStream;
    .end local v17    # "isInlineText":Z
    .end local v25    # "inlineText":Ljava/lang/String;
    .local v8, "filename":Ljava/lang/String;
    .local v9, "inlineText":Ljava/lang/String;
    .local v12, "filepath":Ljava/lang/String;
    .local v22, "isInlineText":Z
    .local v24, "inputStream":Ljava/io/InputStream;
    :goto_10
    const-string/jumbo v2, "payload download: message item not in rcs db yet"

    const-string/jumbo v3, "syncaction"

    const-string/jumbo v4, "syncdirection"

    if-eqz v22, :cond_16

    .line 1076
    :try_start_26
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1077
    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1076
    invoke-virtual {v13, v4, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1078
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v13, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1079
    const-string v3, "is_filetransfer"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v13, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1080
    invoke-virtual {v13, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1081
    const-string v1, "body"

    invoke-virtual {v13, v1, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    move-object/from16 v7, v19

    move-object/from16 v6, v31

    const/4 v3, 0x1

    .end local v19    # "selection":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .local v7, "selection":Ljava/lang/String;
    invoke-virtual {v1, v3, v13, v7, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1084
    if-lez v10, :cond_15

    .line 1085
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v1, v10, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    goto :goto_11

    .line 1087
    :cond_15
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1089
    :goto_11
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 1092
    .local v2, "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget-wide v3, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    const/4 v5, 0x1

    const/16 v17, 0x0

    const/16 v19, 0x0

    move-object/from16 v1, p0

    move-object/from16 v32, v6

    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .local v32, "selectionArgs":[Ljava/lang/String;
    move/from16 v6, v17

    move-object/from16 v33, v7

    .end local v7    # "selection":Ljava/lang/String;
    .local v33, "selection":Ljava/lang/String;
    move/from16 v7, p2

    move-object/from16 v25, v9

    .end local v9    # "inlineText":Ljava/lang/String;
    .restart local v25    # "inlineText":Ljava/lang/String;
    move-object/from16 v9, v19

    move/from16 v19, v10

    move-object v10, v8

    move-object/from16 v8, v30

    .end local v30    # "line":Ljava/lang/String;
    .local v8, "line":Ljava/lang/String;
    .local v10, "filename":Ljava/lang/String;
    .local v19, "_id":I
    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_3

    .line 1095
    .end local v2    # "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    move-object/from16 v34, v11

    move-object v2, v14

    goto/16 :goto_16

    .line 947
    .end local v8    # "line":Ljava/lang/String;
    .end local v10    # "filename":Ljava/lang/String;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferDbId":I
    .end local v19    # "_id":I
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v25    # "inlineText":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v29    # "contentType":Ljava/lang/String;
    .end local v32    # "selectionArgs":[Ljava/lang/String;
    .end local v33    # "selection":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v1, v0

    move-object/from16 v34, v11

    move-object v2, v14

    move/from16 v6, v22

    move-object/from16 v7, v24

    goto/16 :goto_17

    .line 1096
    .local v8, "filename":Ljava/lang/String;
    .restart local v9    # "inlineText":Ljava/lang/String;
    .local v10, "_id":I
    .restart local v12    # "filepath":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "bufferDbId":I
    .local v19, "selection":Ljava/lang/String;
    .restart local v23    # "thumbnail":Ljava/lang/String;
    .restart local v26    # "fileSize":J
    .restart local v29    # "contentType":Ljava/lang/String;
    .restart local v30    # "line":Ljava/lang/String;
    .restart local v31    # "selectionArgs":[Ljava/lang/String;
    :cond_16
    move-object/from16 v25, v9

    move-object/from16 v33, v19

    move-object/from16 v32, v31

    move/from16 v19, v10

    move-object v10, v8

    move-object/from16 v8, v30

    .end local v9    # "inlineText":Ljava/lang/String;
    .end local v30    # "line":Ljava/lang/String;
    .end local v31    # "selectionArgs":[Ljava/lang/String;
    .local v8, "line":Ljava/lang/String;
    .local v10, "filename":Ljava/lang/String;
    .local v19, "_id":I
    .restart local v25    # "inlineText":Ljava/lang/String;
    .restart local v32    # "selectionArgs":[Ljava/lang/String;
    .restart local v33    # "selection":Ljava/lang/String;
    :try_start_27
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_6

    if-eqz v1, :cond_18

    .line 1127
    const/4 v1, 0x0

    :try_start_28
    invoke-static {v1, v11}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_4

    .line 1130
    if-eqz v24, :cond_17

    .line 1131
    :try_start_29
    invoke-virtual/range {v24 .. v24}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_29} :catch_3c

    goto :goto_12

    .line 1133
    :catch_3c
    move-exception v0

    move-object v1, v0

    .line 1134
    .restart local v1    # "e":Ljava/io/IOException;
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_13

    .line 1136
    .end local v1    # "e":Ljava/io/IOException;
    :cond_17
    :goto_12
    nop

    .line 1097
    :goto_13
    return-void

    .line 1129
    .end local v8    # "line":Ljava/lang/String;
    .end local v10    # "filename":Ljava/lang/String;
    .end local v11    # "csRcs":Landroid/database/Cursor;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "cv":Landroid/content/ContentValues;
    .end local v18    # "bufferDbId":I
    .end local v19    # "_id":I
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v25    # "inlineText":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v29    # "contentType":Ljava/lang/String;
    .end local v32    # "selectionArgs":[Ljava/lang/String;
    .end local v33    # "selection":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v1, v0

    move-object v2, v14

    move/from16 v17, v22

    move-object/from16 v7, v24

    goto/16 :goto_1d

    .line 1099
    .restart local v8    # "line":Ljava/lang/String;
    .restart local v10    # "filename":Ljava/lang/String;
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v12    # "filepath":Ljava/lang/String;
    .restart local v13    # "cv":Landroid/content/ContentValues;
    .restart local v18    # "bufferDbId":I
    .restart local v19    # "_id":I
    .restart local v23    # "thumbnail":Ljava/lang/String;
    .restart local v25    # "inlineText":Ljava/lang/String;
    .restart local v26    # "fileSize":J
    .restart local v29    # "contentType":Ljava/lang/String;
    .restart local v32    # "selectionArgs":[Ljava/lang/String;
    .restart local v33    # "selection":Ljava/lang/String;
    :cond_18
    const/4 v1, 0x0

    move-object/from16 v5, v28

    :try_start_2a
    invoke-virtual {v13, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1100
    const-string v5, "file_size"

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1101
    const-string v5, "bytes_transf"

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1102
    const-string v5, "file_path"

    invoke-virtual {v13, v5, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1103
    invoke-static/range {v23 .. v23}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_6

    if-eqz v5, :cond_19

    .line 1104
    :try_start_2b
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1105
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1104
    invoke-virtual {v13, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1106
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v13, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_3

    goto :goto_14

    .line 1108
    :cond_19
    :try_start_2c
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1109
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1108
    invoke-virtual {v13, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1110
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v13, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1112
    :goto_14
    iget-object v3, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    move-object/from16 v5, v32

    move-object/from16 v4, v33

    const/4 v6, 0x1

    .end local v32    # "selectionArgs":[Ljava/lang/String;
    .end local v33    # "selection":Ljava/lang/String;
    .local v4, "selection":Ljava/lang/String;
    .local v5, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {v3, v6, v13, v4, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_6

    .line 1114
    if-lez v19, :cond_1a

    .line 1115
    :try_start_2d
    iget-object v2, v15, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    move/from16 v3, v19

    .end local v19    # "_id":I
    .local v3, "_id":I
    invoke-virtual {v2, v3, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_3

    goto :goto_15

    .line 1117
    .end local v3    # "_id":I
    .restart local v19    # "_id":I
    :cond_1a
    move/from16 v3, v19

    .end local v19    # "_id":I
    .restart local v3    # "_id":I
    :try_start_2e
    sget-object v6, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v6, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1119
    :goto_15
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v6, v7}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    move-object v6, v10

    .end local v10    # "filename":Ljava/lang/String;
    .local v6, "filename":Ljava/lang/String;
    move-object v10, v2

    .line 1122
    .local v10, "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget-wide v1, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_6

    const/4 v7, 0x1

    const/16 v17, 0x1

    const/16 v19, 0x0

    move-object/from16 v9, p0

    move-object/from16 v34, v11

    move-object/from16 v21, v12

    move-object/from16 v20, v29

    .end local v11    # "csRcs":Landroid/database/Cursor;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v29    # "contentType":Ljava/lang/String;
    .local v20, "contentType":Ljava/lang/String;
    .local v21, "filepath":Ljava/lang/String;
    .local v34, "csRcs":Landroid/database/Cursor;
    move-wide v11, v1

    move-object v1, v13

    .end local v13    # "cv":Landroid/content/ContentValues;
    .local v1, "cv":Landroid/content/ContentValues;
    move v13, v7

    move-object v2, v14

    move/from16 v14, v17

    move/from16 v15, p2

    move-object/from16 v16, v8

    move-object/from16 v17, v19

    :try_start_2f
    invoke-virtual/range {v9 .. v17}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_2f
    .catchall {:try_start_2f .. :try_end_2f} :catchall_5

    .line 1127
    .end local v1    # "cv":Landroid/content/ContentValues;
    .end local v3    # "_id":I
    .end local v4    # "selection":Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "filename":Ljava/lang/String;
    .end local v8    # "line":Ljava/lang/String;
    .end local v10    # "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v18    # "bufferDbId":I
    .end local v20    # "contentType":Ljava/lang/String;
    .end local v21    # "filepath":Ljava/lang/String;
    .end local v23    # "thumbnail":Ljava/lang/String;
    .end local v25    # "inlineText":Ljava/lang/String;
    .end local v26    # "fileSize":J
    .end local v34    # "csRcs":Landroid/database/Cursor;
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    :goto_16
    move/from16 v6, v22

    move-object/from16 v7, v24

    move-object/from16 v4, v34

    .end local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v34    # "csRcs":Landroid/database/Cursor;
    goto :goto_19

    .line 947
    :catchall_5
    move-exception v0

    move-object v1, v0

    move/from16 v6, v22

    move-object/from16 v7, v24

    goto :goto_17

    .end local v34    # "csRcs":Landroid/database/Cursor;
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    :catchall_6
    move-exception v0

    move-object/from16 v34, v11

    move-object v2, v14

    move-object v1, v0

    move/from16 v6, v22

    move-object/from16 v7, v24

    .end local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v34    # "csRcs":Landroid/database/Cursor;
    goto :goto_17

    .end local v22    # "isInlineText":Z
    .end local v24    # "inputStream":Ljava/io/InputStream;
    .end local v34    # "csRcs":Landroid/database/Cursor;
    .local v7, "inputStream":Ljava/io/InputStream;
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v17    # "isInlineText":Z
    :catchall_7
    move-exception v0

    move-object/from16 v34, v11

    move-object v2, v14

    move-object v1, v0

    move/from16 v6, v17

    .end local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v34    # "csRcs":Landroid/database/Cursor;
    goto :goto_17

    .line 949
    .end local v17    # "isInlineText":Z
    .end local v34    # "csRcs":Landroid/database/Cursor;
    .local v6, "isInlineText":Z
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    :cond_1b
    move/from16 v17, v6

    move-object/from16 v34, v11

    move-object v2, v14

    .end local v6    # "isInlineText":Z
    .end local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v17    # "isInlineText":Z
    .restart local v34    # "csRcs":Landroid/database/Cursor;
    move-object/from16 v4, v34

    goto :goto_18

    .line 947
    .end local v17    # "isInlineText":Z
    .end local v34    # "csRcs":Landroid/database/Cursor;
    .restart local v6    # "isInlineText":Z
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    :catchall_8
    move-exception v0

    move/from16 v17, v6

    move-object/from16 v34, v11

    move-object v2, v14

    move-object v1, v0

    .end local v6    # "isInlineText":Z
    .end local v7    # "inputStream":Ljava/io/InputStream;
    .end local v11    # "csRcs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :goto_17
    :try_start_30
    throw v1
    :try_end_30
    .catchall {:try_start_30 .. :try_end_30} :catchall_9

    .line 1127
    .restart local v6    # "isInlineText":Z
    .restart local v7    # "inputStream":Ljava/io/InputStream;
    .restart local v34    # "csRcs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_9
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v34

    .end local v34    # "csRcs":Landroid/database/Cursor;
    .local v4, "csRcs":Landroid/database/Cursor;
    :try_start_31
    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v6    # "isInlineText":Z
    .end local v7    # "inputStream":Ljava/io/InputStream;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    throw v3

    .line 949
    .end local v4    # "csRcs":Landroid/database/Cursor;
    .restart local v6    # "isInlineText":Z
    .restart local v7    # "inputStream":Ljava/io/InputStream;
    .restart local v11    # "csRcs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :cond_1c
    move/from16 v17, v6

    move-object v4, v11

    move-object v2, v14

    .line 1127
    .end local v6    # "isInlineText":Z
    .end local v11    # "csRcs":Landroid/database/Cursor;
    .restart local v4    # "csRcs":Landroid/database/Cursor;
    .restart local v17    # "isInlineText":Z
    :goto_18
    move/from16 v6, v17

    .end local v17    # "isInlineText":Z
    .restart local v6    # "isInlineText":Z
    :goto_19
    if-eqz v4, :cond_1d

    const/4 v1, 0x0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_31
    .catchall {:try_start_31 .. :try_end_31} :catchall_a

    goto :goto_1a

    .line 1129
    .end local v4    # "csRcs":Landroid/database/Cursor;
    :catchall_a
    move-exception v0

    move-object v1, v0

    move/from16 v17, v6

    goto :goto_1d

    .line 1130
    :cond_1d
    :goto_1a
    if-eqz v7, :cond_1e

    .line 1131
    :try_start_32
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_32} :catch_3d

    goto :goto_1b

    .line 1133
    :catch_3d
    move-exception v0

    move-object v1, v0

    .line 1134
    .local v1, "e":Ljava/io/IOException;
    sget-object v3, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 1137
    .end local v1    # "e":Ljava/io/IOException;
    goto :goto_1c

    .line 1136
    :cond_1e
    :goto_1b
    nop

    .line 1138
    :goto_1c
    return-void

    .line 1129
    :catchall_b
    move-exception v0

    move/from16 v17, v6

    move-object v2, v14

    move-object v1, v0

    .line 1130
    .end local v6    # "isInlineText":Z
    .restart local v17    # "isInlineText":Z
    :goto_1d
    if-eqz v7, :cond_1f

    .line 1131
    :try_start_33
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_33} :catch_3e

    goto :goto_1e

    .line 1133
    :catch_3e
    move-exception v0

    move-object v3, v0

    .line 1134
    .local v3, "e":Ljava/io/IOException;
    sget-object v4, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1f

    .line 1136
    .end local v3    # "e":Ljava/io/IOException;
    :cond_1f
    :goto_1e
    nop

    :goto_1f
    throw v1
.end method

.method public onRcsPayloadDownloaded(Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;Z)V
    .locals 25
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .param p2, "mIsGoforwardSync"    # Z

    .line 834
    move-object/from16 v10, p0

    const-string/jumbo v1, "thumbnail_path"

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RCS PayLoad downloaded: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, p1

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 835
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 836
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v2

    iget v2, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget-wide v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 835
    invoke-virtual {v0, v2, v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v12

    .line 837
    .local v12, "csRcs":Landroid/database/Cursor;
    if-eqz v12, :cond_c

    :try_start_0
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 838
    const-string v0, "_bufferdbid"

    .line 839
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 838
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    move v14, v0

    .line 840
    .local v14, "bufferDbid":I
    const-string v0, "_id"

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    move v15, v0

    .line 841
    .local v15, "_id":I
    const-string v0, "linenum"

    .line 842
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 841
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 843
    .local v8, "line":Ljava/lang/String;
    const-string v0, "_bufferdbid= ?"

    move-object v9, v0

    .line 844
    .local v9, "selection":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v0, v2, [Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    move-object v7, v0

    .line 845
    .local v7, "selectionArgs":[Ljava/lang/String;
    const-string/jumbo v0, "payloadencoding"

    .line 846
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 845
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    move v6, v0

    .line 847
    .local v6, "encodingMethod":I
    const-string v0, "file_name"

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 848
    .local v5, "filename":Ljava/lang/String;
    nop

    .line 849
    invoke-interface {v12, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 848
    invoke-interface {v12, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    .line 850
    .local v16, "thumbnail":Ljava/lang/String;
    const-string v0, "is_filetransfer"

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    move v3, v0

    .line 851
    .local v3, "isFileTransfer":Z
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "isFileTransfer: "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 852
    const-string v0, "content_type"

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v12, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 853
    .local v13, "contentType":Ljava/lang/String;
    const/4 v2, 0x0

    .line 854
    .local v2, "fileContent":[B
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object/from16 v18, v0

    .line 859
    .local v18, "cv":Landroid/content/ContentValues;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-boolean v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mIsFTThumbnail:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "no decoding defined: "

    move-object/from16 v20, v2

    .end local v2    # "fileContent":[B
    .local v20, "fileContent":[B
    const-string v2, " encoding method: "

    if-eqz v0, :cond_4

    :try_start_1
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 860
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    move/from16 v21, v3

    .end local v3    # "isFileTransfer":Z
    .local v21, "isFileTransfer":Z
    const-string v3, "handle file transfer thumbnail payload part."

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 861
    const/4 v3, 0x0

    .line 863
    .local v3, "thumbnail_path":Ljava/lang/String;
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iget-object v0, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mFTThumbnailFileName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_1

    .line 864
    :try_start_3
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 865
    move-object/from16 v22, v3

    .end local v3    # "thumbnail_path":Ljava/lang/String;
    .local v22, "thumbnail_path":Ljava/lang/String;
    :try_start_4
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v3

    iget-object v3, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mFTThumbnailFileName:Ljava/lang/String;

    .line 864
    const/4 v11, 0x0

    invoke-static {v0, v3, v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object v3, v0

    .end local v22    # "thumbnail_path":Ljava/lang/String;
    .local v0, "thumbnail_path":Ljava/lang/String;
    goto :goto_1

    .line 881
    .end local v0    # "thumbnail_path":Ljava/lang/String;
    .restart local v22    # "thumbnail_path":Ljava/lang/String;
    :catch_0
    move-exception v0

    move/from16 v23, v14

    move-object/from16 v2, v20

    move-object/from16 v3, v22

    goto/16 :goto_3

    .end local v22    # "thumbnail_path":Ljava/lang/String;
    .restart local v3    # "thumbnail_path":Ljava/lang/String;
    :catch_1
    move-exception v0

    move-object/from16 v22, v3

    move/from16 v23, v14

    move-object/from16 v2, v20

    .end local v3    # "thumbnail_path":Ljava/lang/String;
    .restart local v22    # "thumbnail_path":Ljava/lang/String;
    goto/16 :goto_3

    .line 867
    .end local v22    # "thumbnail_path":Ljava/lang/String;
    .restart local v3    # "thumbnail_path":Ljava/lang/String;
    :cond_1
    move-object/from16 v22, v3

    .end local v3    # "thumbnail_path":Ljava/lang/String;
    .restart local v22    # "thumbnail_path":Ljava/lang/String;
    :try_start_5
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    .line 868
    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 867
    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 869
    .local v0, "thumbnailFileName":Ljava/lang/String;
    iget-object v3, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v11, 0x0

    invoke-static {v3, v0, v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 871
    .end local v0    # "thumbnailFileName":Ljava/lang/String;
    .end local v22    # "thumbnail_path":Ljava/lang/String;
    .restart local v3    # "thumbnail_path":Ljava/lang/String;
    :goto_1
    :try_start_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move/from16 v23, v14

    .end local v14    # "bufferDbid":I
    .local v23, "bufferDbid":I
    :try_start_7
    const-string v14, "generated thumbnail file path: "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 872
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v0

    if-ne v0, v6, :cond_2

    .line 873
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-object v2, v0

    .line 874
    .end local v20    # "fileContent":[B
    .restart local v2    # "fileContent":[B
    :try_start_8
    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_2

    .line 881
    :catch_2
    move-exception v0

    goto :goto_3

    .line 875
    .end local v2    # "fileContent":[B
    .restart local v20    # "fileContent":[B
    :cond_2
    :try_start_9
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v0

    if-ne v0, v6, :cond_3

    .line 876
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-object v2, v0

    .line 877
    .end local v20    # "fileContent":[B
    .restart local v2    # "fileContent":[B
    :try_start_a
    invoke-static {v2, v3}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    goto :goto_2

    .line 879
    .end local v2    # "fileContent":[B
    .restart local v20    # "fileContent":[B
    :cond_3
    :try_start_b
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    move-object/from16 v2, v20

    .line 883
    .end local v20    # "fileContent":[B
    .restart local v2    # "fileContent":[B
    :goto_2
    goto :goto_4

    .line 881
    .end local v2    # "fileContent":[B
    .restart local v20    # "fileContent":[B
    :catch_3
    move-exception v0

    move-object/from16 v2, v20

    goto :goto_3

    .end local v23    # "bufferDbid":I
    .restart local v14    # "bufferDbid":I
    :catch_4
    move-exception v0

    move/from16 v23, v14

    move-object/from16 v2, v20

    .end local v14    # "bufferDbid":I
    .restart local v23    # "bufferDbid":I
    goto :goto_3

    .end local v3    # "thumbnail_path":Ljava/lang/String;
    .end local v23    # "bufferDbid":I
    .restart local v14    # "bufferDbid":I
    .restart local v22    # "thumbnail_path":Ljava/lang/String;
    :catch_5
    move-exception v0

    move/from16 v23, v14

    move-object/from16 v2, v20

    move-object/from16 v3, v22

    .end local v14    # "bufferDbid":I
    .restart local v23    # "bufferDbid":I
    goto :goto_3

    .end local v22    # "thumbnail_path":Ljava/lang/String;
    .end local v23    # "bufferDbid":I
    .restart local v3    # "thumbnail_path":Ljava/lang/String;
    .restart local v14    # "bufferDbid":I
    :catch_6
    move-exception v0

    move-object/from16 v22, v3

    move/from16 v23, v14

    move-object/from16 v2, v20

    .line 882
    .end local v14    # "bufferDbid":I
    .end local v20    # "fileContent":[B
    .local v0, "e":Ljava/io/IOException;
    .restart local v2    # "fileContent":[B
    .restart local v23    # "bufferDbid":I
    :goto_3
    :try_start_c
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 884
    .end local v0    # "e":Ljava/io/IOException;
    :goto_4
    move-object/from16 v11, v18

    .end local v18    # "cv":Landroid/content/ContentValues;
    .local v11, "cv":Landroid/content/ContentValues;
    invoke-virtual {v11, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 885
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mIsFTThumbnail:Z

    .line 886
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mFTThumbnailFileName:Ljava/lang/String;

    .line 887
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v0

    iput-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mPayloadThumbnailUrl:Ljava/lang/String;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 888
    .end local v3    # "thumbnail_path":Ljava/lang/String;
    move-object v0, v2

    goto/16 :goto_a

    .line 859
    .end local v2    # "fileContent":[B
    .end local v11    # "cv":Landroid/content/ContentValues;
    .end local v21    # "isFileTransfer":Z
    .end local v23    # "bufferDbid":I
    .local v3, "isFileTransfer":Z
    .restart local v14    # "bufferDbid":I
    .restart local v18    # "cv":Landroid/content/ContentValues;
    .restart local v20    # "fileContent":[B
    :cond_4
    move/from16 v21, v3

    move/from16 v23, v14

    move-object/from16 v11, v18

    .line 889
    .end local v3    # "isFileTransfer":Z
    .end local v14    # "bufferDbid":I
    .end local v18    # "cv":Landroid/content/ContentValues;
    .restart local v11    # "cv":Landroid/content/ContentValues;
    .restart local v21    # "isFileTransfer":Z
    .restart local v23    # "bufferDbid":I
    const/4 v1, 0x0

    .line 890
    .local v1, "filepath":Ljava/lang/String;
    const/4 v3, 0x0

    .line 892
    .local v3, "fileSize":I
    :try_start_d
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mContext:Landroid/content/Context;

    const/4 v14, 0x0

    invoke-static {v0, v5, v14}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .line 893
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_b
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    move/from16 v18, v3

    .end local v3    # "fileSize":I
    .local v18, "fileSize":I
    :try_start_e
    const-string v3, "generated file path: "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 894
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v0

    if-ne v0, v6, :cond_6

    .line 895
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V

    .line 896
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0

    array-length v4, v0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_a
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    move/from16 v19, v4

    goto :goto_5

    :cond_5
    const/16 v19, 0x0

    :goto_5
    move/from16 v3, v19

    .line 897
    .end local v18    # "fileSize":I
    .restart local v3    # "fileSize":I
    :try_start_f
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_7
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    move-object v2, v0

    move/from16 v24, v3

    move-object v3, v2

    move/from16 v2, v24

    .end local v20    # "fileContent":[B
    .restart local v2    # "fileContent":[B
    goto :goto_7

    .line 905
    .end local v2    # "fileContent":[B
    .restart local v20    # "fileContent":[B
    :catch_7
    move-exception v0

    move v2, v3

    goto :goto_8

    .line 898
    .end local v3    # "fileSize":I
    .restart local v18    # "fileSize":I
    :cond_6
    :try_start_10
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v0

    if-ne v0, v6, :cond_8

    .line 899
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getData()[B

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_a
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    move-object v3, v0

    .line 900
    .end local v20    # "fileContent":[B
    .local v3, "fileContent":[B
    if-eqz v3, :cond_7

    :try_start_11
    array-length v4, v3
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_11} :catch_8
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    move v2, v4

    goto :goto_6

    .line 905
    :catch_8
    move-exception v0

    move-object/from16 v20, v3

    move/from16 v2, v18

    goto :goto_8

    .line 901
    .end local v18    # "fileSize":I
    .local v2, "fileSize":I
    :cond_7
    :goto_6
    :try_start_12
    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_9
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    goto :goto_7

    .line 905
    :catch_9
    move-exception v0

    move-object/from16 v20, v3

    goto :goto_8

    .line 903
    .end local v2    # "fileSize":I
    .end local v3    # "fileContent":[B
    .restart local v18    # "fileSize":I
    .restart local v20    # "fileContent":[B
    :cond_8
    :try_start_13
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_13} :catch_a
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    move/from16 v2, v18

    move-object/from16 v3, v20

    .line 907
    .end local v18    # "fileSize":I
    .end local v20    # "fileContent":[B
    .restart local v2    # "fileSize":I
    .restart local v3    # "fileContent":[B
    :goto_7
    goto :goto_9

    .line 905
    .end local v2    # "fileSize":I
    .end local v3    # "fileContent":[B
    .restart local v18    # "fileSize":I
    .restart local v20    # "fileContent":[B
    :catch_a
    move-exception v0

    move/from16 v2, v18

    goto :goto_8

    .end local v18    # "fileSize":I
    .local v3, "fileSize":I
    :catch_b
    move-exception v0

    move/from16 v18, v3

    move/from16 v2, v18

    .line 906
    .end local v3    # "fileSize":I
    .restart local v0    # "e":Ljava/io/IOException;
    .restart local v2    # "fileSize":I
    :goto_8
    :try_start_14
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    move-object/from16 v3, v20

    .line 908
    .end local v0    # "e":Ljava/io/IOException;
    .end local v20    # "fileContent":[B
    .local v3, "fileContent":[B
    :goto_9
    const-string v0, "file_size"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v11, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 909
    const-string v0, "bytes_transf"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v11, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 910
    const-string v0, "file_path"

    invoke-virtual {v11, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v3

    .line 912
    .end local v1    # "filepath":Ljava/lang/String;
    .end local v2    # "fileSize":I
    .end local v3    # "fileContent":[B
    .local v0, "fileContent":[B
    :goto_a
    invoke-static/range {v16 .. v16}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_0

    const-string/jumbo v2, "syncaction"

    const-string/jumbo v3, "syncdirection"

    if-eqz v1, :cond_9

    .line 913
    :try_start_15
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 914
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 913
    invoke-virtual {v11, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 915
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_b

    .line 917
    :cond_9
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 918
    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 917
    invoke-virtual {v11, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 919
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v11, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 921
    :goto_b
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Check the message if needed to parse to GLS. contentType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    if-eqz v13, :cond_a

    const-string v1, "application/vnd.gsma.rcspushlocation+xml"

    invoke-virtual {v13, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 923
    const-string v1, "ext_info"

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/utils/Util;->getGlsExtInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 925
    :cond_a
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v11, v9, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 927
    if-lez v15, :cond_b

    .line 928
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v1, v15, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSMessageDb(ILandroid/content/ContentValues;)I

    goto :goto_c

    .line 930
    :cond_b
    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "payload download: message item not in rcs db yet"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 932
    :goto_c
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v2, v1, v3}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    .line 935
    .local v2, "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;->getBufferDBChangeParam()Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    move-result-object v1

    iget-wide v3, v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    const/4 v14, 0x1

    const/16 v17, 0x0

    move-object/from16 v1, p0

    move/from16 v18, v21

    .end local v21    # "isFileTransfer":Z
    .local v18, "isFileTransfer":Z
    move-object/from16 v19, v5

    .end local v5    # "filename":Ljava/lang/String;
    .local v19, "filename":Ljava/lang/String;
    move v5, v14

    move v14, v6

    .end local v6    # "encodingMethod":I
    .local v14, "encodingMethod":I
    move/from16 v6, v18

    move-object/from16 v20, v7

    .end local v7    # "selectionArgs":[Ljava/lang/String;
    .local v20, "selectionArgs":[Ljava/lang/String;
    move/from16 v7, p2

    move-object/from16 v21, v9

    .end local v9    # "selection":Ljava/lang/String;
    .local v21, "selection":Ljava/lang/String;
    move-object/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    goto :goto_d

    .line 835
    .end local v0    # "fileContent":[B
    .end local v2    # "param":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .end local v8    # "line":Ljava/lang/String;
    .end local v11    # "cv":Landroid/content/ContentValues;
    .end local v13    # "contentType":Ljava/lang/String;
    .end local v14    # "encodingMethod":I
    .end local v15    # "_id":I
    .end local v16    # "thumbnail":Ljava/lang/String;
    .end local v18    # "isFileTransfer":Z
    .end local v19    # "filename":Ljava/lang/String;
    .end local v20    # "selectionArgs":[Ljava/lang/String;
    .end local v21    # "selection":Ljava/lang/String;
    .end local v23    # "bufferDbid":I
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v12    # "csRcs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_16
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    .line 939
    .restart local v12    # "csRcs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/ParamOMAresponseforBufDB;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_c
    :goto_d
    if-eqz v12, :cond_d

    const/4 v1, 0x0

    invoke-static {v1, v12}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 940
    .end local v12    # "csRcs":Landroid/database/Cursor;
    :cond_d
    return-void
.end method

.method public onUpdateFromDeviceMsgAppFetch(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;Z)V
    .locals 22
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .param p2, "mIsGoforwardSync"    # Z

    .line 1450
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetch: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1451
    const/4 v1, 0x0

    .line 1452
    .local v1, "origDirection":I
    const/4 v2, 0x0

    .line 1453
    .local v2, "origAction":I
    const/4 v3, 0x0

    .line 1454
    .local v3, "line":Ljava/lang/String;
    iget-object v0, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-wide v5, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-virtual {v0, v4, v5, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryTablewithBufferDbId(IJ)Landroid/database/Cursor;

    move-result-object v4

    .line 1456
    .local v4, "cursor":Landroid/database/Cursor;
    const-string/jumbo v0, "syncaction"

    const-string/jumbo v5, "syncdirection"

    if-eqz v4, :cond_0

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1457
    nop

    .line 1458
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1457
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v1, v6

    .line 1459
    nop

    .line 1460
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1459
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    move v2, v6

    .line 1461
    const-string v6, "linenum"

    .line 1462
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 1461
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v6

    move v12, v1

    move v13, v2

    move-object v14, v3

    goto :goto_0

    .line 1454
    :catchall_0
    move-exception v0

    move v5, v2

    move v2, v1

    move-object v1, v0

    .end local v1    # "origDirection":I
    .end local v2    # "origAction":I
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .end local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .end local p2    # "mIsGoforwardSync":Z
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1464
    .local v2, "origDirection":I
    .restart local v3    # "line":Ljava/lang/String;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .local v5, "origAction":I
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;
    .restart local p1    # "para":Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;
    .restart local p2    # "mIsGoforwardSync":Z
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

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

    invoke-static {v1, v4}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1465
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_1
    iget-object v15, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    iget v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mDbTableContractIndex:I

    iget-wide v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    .line 1467
    invoke-static {v12}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move-result-object v19

    .line 1468
    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->valueOf(I)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-result-object v20

    iget-object v4, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1465
    move/from16 v16, v1

    move-wide/from16 v17, v2

    move-object/from16 v21, v4

    invoke-virtual/range {v15 .. v21}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;->getSetFlagsForMsgResponse(IJLcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    move-result-object v15

    .line 1469
    .local v15, "setParam":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    iget-boolean v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    if-eqz v1, :cond_2

    .line 1470
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    move-object v9, v1

    .line 1471
    .local v9, "cv":Landroid/content/ContentValues;
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v5, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1472
    iget-object v1, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v9, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1473
    const-string v0, "_bufferdbid=?"

    .line 1474
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    iget-wide v3, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    move-object v8, v1

    .line 1475
    .local v8, "selectionArgs":[Ljava/lang/String;
    iget-object v1, v10, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget v2, v11, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    invoke-virtual {v1, v2, v9, v0, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1476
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

    invoke-virtual/range {v1 .. v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 1479
    .end local v0    # "select":Ljava/lang/String;
    .end local v17    # "selectionArgs":[Ljava/lang/String;
    .end local v18    # "cv":Landroid/content/ContentValues;
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetch: setParam.mIsChanged :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v15, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mIsChanged:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1480
    return-void
.end method

.method public onUpdateFromDeviceMsgAppFetchFailed(Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;)V
    .locals 4
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;

    .line 1484
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceMsgAppFetchFailed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1485
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mTableindex:I

    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceMsgAppFetchUpdateParam;->mBufferRowId:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateAppFetchingFailed(IJ)V

    .line 1486
    return-void
.end method

.method public onUpdateFromDeviceSession(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    .line 1301
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1302
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag:[I

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1308
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not handled yet"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1310
    goto :goto_0

    .line 1304
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNewSessionInserted(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V

    .line 1305
    nop

    .line 1314
    :goto_0
    return-void
.end method

.method public onUpdateFromDeviceSessionPartcpts(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V
    .locals 3
    .param p1, "para"    # Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;

    .line 1276
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onUpdateFromDeviceSessionPartcpts: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1277
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler$1;->$SwitchMap$com$sec$internal$ims$cmstore$CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag:[I

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 1283
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;->mUpdateType:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not handled yet"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1285
    goto :goto_0

    .line 1279
    :cond_1
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->onNewPartcptsInserted(Lcom/sec/internal/ims/cmstore/params/DeviceSessionPartcptsUpdateParam;)V

    .line 1280
    nop

    .line 1289
    :goto_0
    return-void
.end method

.method public queryAllSession()Landroid/database/Cursor;
    .locals 1

    .line 1441
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryAllSession()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryImdnMessagesToUpload()Landroid/database/Cursor;
    .locals 1

    .line 1425
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryImdnMessagesToUpload()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "url"    # Ljava/lang/String;

    .line 1429
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryRCSMessagesBySycnDirection(ILjava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "tableIndex"    # I
    .param p2, "syncDirection"    # Ljava/lang/String;

    .line 1437
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryMessageBySyncDirection(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryRCSMessagesToUpload()Landroid/database/Cursor;
    .locals 1

    .line 1421
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRCSMessagesToUpload()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToCloudUnsyncedRcs()Landroid/database/Cursor;
    .locals 1

    .line 1413
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryToCloudUnsyncedRcs()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToDeviceUnDownloadedRcs(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "linenum"    # Ljava/lang/String;

    .line 1409
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryToDeviceUnDownloadedRcs(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToDeviceUnsyncedRcs()Landroid/database/Cursor;
    .locals 1

    .line 1417
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryToDeviceUnsyncedRcs()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "line"    # Ljava/lang/String;

    .line 1405
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public wipeOutData(ILjava/lang/String;)V
    .locals 1
    .param p1, "tableindex"    # I
    .param p2, "line"    # Ljava/lang/String;

    .line 2149
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mBufferDbQuery:Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteAllUsingLineAndTableIndex(ILjava/lang/String;)V

    .line 2150
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/RcsScheduler;->mSummaryDB:Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/SummaryQueryBuilder;->deleteAllUsingLineAndTableIndex(ILjava/lang/String;)V

    .line 2151
    return-void
.end method
