.class public Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;
.super Landroid/os/Handler;
.source "BaseMessagingScheduler.java"


# static fields
.field protected static final MAX_NOT_SYNC_TIME:J = 0xf731400L

.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected final mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

.field protected final mContext:Landroid/content/Context;

.field protected mDbTableContractIndex:I

.field protected final mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

.field protected mMaxNumMsgsNotifyAppInIntent:I

.field protected final mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 27
    const-class v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;Landroid/os/Looper;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "rule"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;
    .param p3, "deviceDataListener"    # Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;
    .param p4, "callback"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;
    .param p5, "looper"    # Landroid/os/Looper;

    .line 40
    invoke-direct {p0, p5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 34
    const/16 v0, 0x14

    iput v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mMaxNumMsgsNotifyAppInIntent:I

    .line 41
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mContext:Landroid/content/Context;

    .line 42
    iput-object p2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mScheduleRule:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule;

    .line 43
    iput-object p3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    .line 44
    iput-object p4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 45
    return-void
.end method


# virtual methods
.method public deleteMessageFromCloud(IJLjava/lang/String;Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;)V
    .locals 16
    .param p1, "tableindex"    # I
    .param p2, "bufferID"    # J
    .param p4, "line"    # Ljava/lang/String;
    .param p5, "bufferDbQuery"    # Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;

    .line 172
    move-object/from16 v0, p5

    sget-object v1, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "deleteMessageFromCloud: bufferID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v10, p2

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    if-nez v0, :cond_0

    .line 175
    return-void

    .line 178
    :cond_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 179
    .local v1, "cv":Landroid/content/ContentValues;
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "syncdirection"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 180
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string/jumbo v3, "syncaction"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 182
    const-string v2, "_bufferdbid=?"

    .line 183
    .local v2, "select":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static/range {p2 .. p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    .line 185
    .local v3, "selectionArgs":[Ljava/lang/String;
    move/from16 v12, p1

    invoke-virtual {v0, v12, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 187
    new-instance v4, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v4}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    move-object v13, v4

    .line 188
    .local v13, "changelist":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v14, v13, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v15, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    const/4 v8, 0x0

    move-object v4, v15

    move/from16 v5, p1

    move-wide/from16 v6, p2

    move-object/from16 v9, p4

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;)V

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 191
    move-object/from16 v4, p0

    iget-object v5, v4, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v5, v13}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpdate(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 192
    return-void
.end method

.method public getAppTypeString(I)Ljava/lang/String;
    .locals 2
    .param p1, "tableIndex"    # I

    .line 94
    const/4 v0, 0x0

    .line 95
    .local v0, "value":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    const/16 v1, 0xe

    if-eq p1, v1, :cond_0

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_0

    const/16 v1, 0xb

    if-eq p1, v1, :cond_0

    const/16 v1, 0xc

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 109
    :pswitch_0
    const-string v0, "VVMDATA"

    .line 110
    goto :goto_0

    .line 112
    :pswitch_1
    const-string v0, "CALLLOGDATA"

    .line 113
    goto :goto_0

    .line 103
    :cond_0
    :pswitch_2
    const-string v0, "MessageApp"

    .line 104
    nop

    .line 117
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public getMessageTypeString(IZ)Ljava/lang/String;
    .locals 2
    .param p1, "tableIndex"    # I
    .param p2, "isRCSFT"    # Z

    .line 48
    const/4 v0, 0x0

    .line 49
    .local v0, "value":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v1, 0x3

    if-eq p1, v1, :cond_3

    const/4 v1, 0x4

    if-eq p1, v1, :cond_2

    const/16 v1, 0xb

    if-eq p1, v1, :cond_1

    const/16 v1, 0xc

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 70
    :pswitch_0
    const-string v0, "FAX"

    .line 71
    goto :goto_0

    .line 85
    :pswitch_1
    const-string v0, "PROFILE"

    .line 86
    goto :goto_0

    .line 82
    :pswitch_2
    const-string v0, "PIN"

    .line 83
    goto :goto_0

    .line 79
    :pswitch_3
    const-string v0, "GREETING"

    .line 80
    goto :goto_0

    .line 76
    :pswitch_4
    const-string v0, "VVMDATA"

    .line 77
    goto :goto_0

    .line 73
    :pswitch_5
    const-string v0, "CALLLOGDATA"

    .line 74
    goto :goto_0

    .line 67
    :cond_0
    const-string v0, "FT"

    .line 68
    goto :goto_0

    .line 64
    :cond_1
    const-string v0, "CHAT"

    .line 65
    goto :goto_0

    .line 54
    :cond_2
    const-string v0, "MMS"

    .line 55
    goto :goto_0

    .line 51
    :cond_3
    const-string v0, "SMS"

    .line 52
    goto :goto_0

    .line 57
    :cond_4
    if-eqz p2, :cond_5

    .line 58
    const-string v0, "FT"

    goto :goto_0

    .line 60
    :cond_5
    const-string v0, "CHAT"

    .line 62
    nop

    .line 90
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public handleOutPutParamSyncFlagSet(Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;JIZZLjava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 15
    .param p1, "setParam"    # Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .param p2, "bufferDbId"    # J
    .param p4, "tableIndex"    # I
    .param p5, "isFt"    # Z
    .param p6, "mIsGoforwardSync"    # Z
    .param p7, "line"    # Ljava/lang/String;
    .param p8, "changelist"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 123
    move-object v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p4

    move/from16 v10, p6

    move-object/from16 v11, p8

    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "handleOutPutParamSyncFlagSet: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " , mIsGoforwardSync: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_0
    if-nez v10, :cond_2

    .line 127
    if-nez v11, :cond_1

    .line 128
    new-instance v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v2}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    move-object v12, v2

    .line 129
    .local v12, "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    iget-object v13, v12, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v14, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v2, v14

    move/from16 v3, p4

    move-wide/from16 v4, p2

    move/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object v2, v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mDeviceDataChangeListener:Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;

    invoke-interface {v2, v12}, Lcom/sec/internal/ims/cmstore/interfaces/IDeviceDataChangeListener;->sendDeviceUpdate(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V

    .line 132
    .end local v12    # "list":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    move-wide/from16 v5, p2

    move/from16 v3, p5

    goto :goto_1

    .line 133
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    const-string v3, "handleOutPutParamSyncFlagSet: BufferDBChangeParamList not null, add to list and send to netapi module later"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    iget-object v12, v11, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    new-instance v13, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    move-object v2, v13

    move/from16 v3, p4

    move-wide/from16 v4, p2

    move/from16 v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v2 .. v8}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;-><init>(IJZLjava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-wide/from16 v5, p2

    move/from16 v3, p5

    goto :goto_1

    .line 139
    :cond_2
    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v1, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v3, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 140
    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 144
    :cond_3
    sget-object v2, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    const-string v3, "handleOutPutParamSyncFlagSet: transaction done"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-wide/from16 v5, p2

    move/from16 v3, p5

    goto :goto_1

    .line 141
    :cond_4
    :goto_0
    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->getAppTypeString(I)Ljava/lang/String;

    move-result-object v2

    .line 142
    move/from16 v3, p5

    invoke-virtual {p0, v9, v3}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->getMessageTypeString(IZ)Ljava/lang/String;

    move-result-object v4

    .line 141
    move-wide/from16 v5, p2

    invoke-virtual {p0, v2, v4, v5, v6}, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V

    .line 146
    :goto_1
    return-void
.end method

.method public msgAppFetchBuffer(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "cs"    # Landroid/database/Cursor;
    .param p2, "appType"    # Ljava/lang/String;
    .param p3, "type"    # Ljava/lang/String;

    .line 195
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "msgAppFetchBuffer: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 198
    .local v0, "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    :goto_0
    nop

    .line 199
    const-string v1, "_bufferdbid"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 198
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 200
    .local v1, "bufferDBid":I
    new-instance v2, Lcom/google/gson/JsonObject;

    invoke-direct {v2}, Lcom/google/gson/JsonObject;-><init>()V

    .line 201
    .local v2, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v2, v4, v3}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0, v2}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 203
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v3

    iget v4, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mMaxNumMsgsNotifyAppInIntent:I

    if-ne v3, v4, :cond_0

    .line 204
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, p2, p3, v4}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    new-instance v3, Lcom/google/gson/JsonArray;

    invoke-direct {v3}, Lcom/google/gson/JsonArray;-><init>()V

    move-object v0, v3

    .line 207
    .end local v1    # "bufferDBid":I
    .end local v2    # "jsobjct":Lcom/google/gson/JsonObject;
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_2

    .line 208
    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 209
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p2, p3, v2}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    :cond_1
    return-void

    .line 207
    :cond_2
    goto :goto_0
.end method

.method public notifyInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V
    .locals 2
    .param p1, "applicationType"    # Ljava/lang/String;
    .param p2, "msgType"    # Ljava/lang/String;
    .param p3, "line"    # Ljava/lang/String;
    .param p4, "status"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;

    .line 161
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    const-string v1, "notifyInitialSyncStatus"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyAppInitialSyncStatus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$InitialSyncStatusFlag;)V

    .line 163
    return-void
.end method

.method public notifyMsgAppCldNotification(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 4
    .param p1, "appType"    # Ljava/lang/String;
    .param p2, "type"    # Ljava/lang/String;
    .param p3, "bufferDbId"    # J

    .line 150
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyMsgAppCldNotification, type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " bufferDbId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 152
    .local v0, "jsonArrayRowIds":Lcom/google/gson/JsonArray;
    new-instance v1, Lcom/google/gson/JsonObject;

    invoke-direct {v1}, Lcom/google/gson/JsonObject;-><init>()V

    .line 153
    .local v1, "jsobjct":Lcom/google/gson/JsonObject;
    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v3, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V

    .line 155
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->mCallbackMsgApp:Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, p1, p2, v3}, Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;->notifyCloudMessageUpdate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    return-void
.end method

.method public wipeOutData(ILjava/lang/String;)V
    .locals 3
    .param p1, "tableindex"    # I
    .param p2, "line"    # Ljava/lang/String;

    .line 167
    sget-object v0, Lcom/sec/internal/ims/cmstore/syncschedulers/BaseMessagingScheduler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteAllUsingLineAndType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " , line = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    return-void
.end method
