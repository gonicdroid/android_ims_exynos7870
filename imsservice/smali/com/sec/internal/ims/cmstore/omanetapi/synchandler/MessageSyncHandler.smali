.class public Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;
.super Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler;
.source "MessageSyncHandler.java"


# static fields
.field public static final MAX_PAYLOAD_SIZE:I = 0x6400000

.field public static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V
    .locals 0
    .param p1, "looper"    # Landroid/os/Looper;
    .param p2, "context"    # Landroid/content/Context;
    .param p3, "APIEventListener"    # Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;
    .param p4, "uicallback"    # Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;
    .param p5, "line"    # Ljava/lang/String;
    .param p6, "type"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    .line 39
    invoke-direct/range {p0 .. p6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler;-><init>(Landroid/os/Looper;Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/INetAPIEventListener;Lcom/sec/internal/ims/cmstore/interfaces/IUIEventCallback;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)V

    .line 40
    return-void
.end method

.method private setDownloadQueueInternal(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 241
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setWorkingQueue :: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingDownloadQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 243
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMsgDownloadQueue size : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingDownloadQueue:Ljava/util/Queue;

    invoke-interface {v2}, Ljava/util/Queue;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    return-void
.end method

.method private setUploadQueueInternal(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V
    .locals 3
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 247
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setUploadQueueInternal: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingUploadQueue:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 249
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMsgUploadQueue size : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingUploadQueue:Ljava/util/Queue;

    invoke-interface {v2}, Ljava/util/Queue;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    return-void
.end method


# virtual methods
.method protected makeBulkUploadBody(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/sec/internal/omanetapi/nms/data/Object;",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation

    .line 204
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "makeBulkUploadBody: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 206
    return-object v0

    .line 209
    :cond_0
    const/4 v1, 0x0

    .line 211
    .local v1, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x3

    const/16 v4, 0xd

    if-ne v2, v3, :cond_1

    .line 212
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "setMsgUploadQueue SMS"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getSmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v1

    goto :goto_0

    .line 214
    :cond_1
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_2

    .line 215
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "setMsgUploadQueue pdu"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getMmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v1

    goto :goto_0

    .line 217
    :cond_2
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    .line 218
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "setMsgUploadQueue RCS"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getRCSObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v1

    goto :goto_0

    .line 220
    :cond_3
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v2, v4, :cond_4

    .line 221
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "setMsgUploadQueue imdn"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getImdnObjectPair(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v1

    goto :goto_0

    .line 224
    :cond_4
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "illegal message type from buffer DB : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :goto_0
    if-eqz v1, :cond_7

    .line 229
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v2, v4, :cond_5

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v2, :cond_5

    .line 231
    return-object v0

    .line 232
    :cond_5
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-eq v2, v4, :cond_7

    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v2, :cond_6

    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v2, :cond_7

    .line 234
    :cond_6
    return-object v0

    .line 237
    :cond_7
    return-object v1
.end method

.method protected makeBulkUploadparameter()V
    .locals 15

    .line 266
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setBulkUploadQueue: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    const/4 v0, 0x0

    .line 268
    .local v0, "postBodySize":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 270
    .local v1, "objects":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/omanetapi/nms/data/Object;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 272
    .local v2, "postBodys":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v3

    .line 274
    .local v3, "telCtn":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v4

    invoke-interface {v4}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->getMaxBulkDeleteEntry()I

    move-result v4

    .line 275
    .local v4, "maxEntryBulkUpload":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "maxEntryBulkUpload: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " listsize: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    .line 276
    invoke-interface {v7}, Ljava/util/Queue;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 275
    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    const/4 v5, 0x1

    if-gt v4, v5, :cond_0

    .line 279
    const/16 v4, 0x64

    .line 282
    :cond_0
    new-instance v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    invoke-direct {v5}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;-><init>()V

    .line 283
    .local v5, "changeList":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;
    :goto_0
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v6}, Ljava/util/Queue;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 284
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v6}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 285
    .local v6, "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    if-nez v6, :cond_1

    .line 286
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v8, "BufferDBChangeParam is Null."

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v7}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 288
    goto :goto_0

    .line 291
    :cond_1
    nop

    .line 292
    invoke-virtual {p0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->makeBulkUploadBody(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v7

    .line 293
    .local v7, "changePair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    const-string v8, "null body in pair"

    if-nez v7, :cond_2

    .line 294
    iget-object v9, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v9}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 295
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    invoke-static {v9, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    goto :goto_0

    .line 299
    :cond_2
    iget-object v9, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 300
    .local v9, "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-object v10, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    .line 302
    .local v10, "postBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    if-eqz v9, :cond_6

    if-nez v10, :cond_3

    goto :goto_1

    .line 308
    :cond_3
    int-to-long v11, v0

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getBodySize()J

    move-result-wide v13

    add-long/2addr v11, v13

    const-wide/32 v13, 0x6400000

    cmp-long v8, v11, v13

    if-lez v8, :cond_4

    .line 309
    goto :goto_2

    .line 311
    :cond_4
    int-to-long v11, v0

    invoke-virtual {v10}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->getBodySize()J

    move-result-wide v13

    add-long/2addr v11, v13

    long-to-int v0, v11

    .line 312
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "postBodySize is: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    iget-object v8, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 314
    iget-object v8, v7, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    iget-object v8, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    iget-object v8, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v8}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 317
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-lt v8, v4, :cond_5

    .line 318
    goto :goto_2

    .line 320
    .end local v6    # "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .end local v7    # "changePair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v9    # "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v10    # "postBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_5
    goto/16 :goto_0

    .line 303
    .restart local v6    # "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .restart local v7    # "changePair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v9    # "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v10    # "postBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_6
    :goto_1
    iget-object v11, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v11}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 304
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    invoke-static {v11, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    goto/16 :goto_0

    .line 322
    .end local v6    # "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .end local v7    # "changePair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v9    # "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v10    # "postBody":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_7
    :goto_2
    iget-object v6, v5, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    .line 323
    new-instance v6, Lcom/sec/internal/omanetapi/nms/data/ObjectList;

    invoke-direct {v6}, Lcom/sec/internal/omanetapi/nms/data/ObjectList;-><init>()V

    .line 324
    .local v6, "objList":Lcom/sec/internal/omanetapi/nms/data/ObjectList;
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    new-array v7, v7, [Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-interface {v1, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Lcom/sec/internal/omanetapi/nms/data/Object;

    iput-object v7, v6, Lcom/sec/internal/omanetapi/nms/data/ObjectList;->object:[Lcom/sec/internal/omanetapi/nms/data/Object;

    .line 325
    new-instance v7, Landroid/util/Pair;

    invoke-direct {v7, v6, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 328
    .local v7, "uploadObjectInfo":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/ObjectList;Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;>;"
    new-instance v8, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;

    invoke-direct {v8, v7, v5, v3}, Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;-><init>(Landroid/util/Pair;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;Ljava/lang/String;)V

    iput-object v8, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkCreation:Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;

    .line 329
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "bulk upload count:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 331
    .end local v6    # "objList":Lcom/sec/internal/omanetapi/nms/data/ObjectList;
    .end local v7    # "uploadObjectInfo":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/ObjectList;Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;>;"
    :cond_8
    return-void
.end method

.method protected peekBulkUploadQueue()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 2

    .line 334
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "peekBulkUploadQueue: "

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 335
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkCreation:Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;

    if-nez v0, :cond_0

    .line 336
    const/4 v0, 0x0

    return-object v0

    .line 338
    :cond_0
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkCreation:Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageBulkCreation;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamBulkCreation;)V

    return-object v0
.end method

.method protected peekDownloadQueue()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 9

    .line 53
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingDownloadQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 54
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "peekDownloadQueue: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 56
    return-object v1

    .line 58
    :cond_0
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    .line 59
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v3, "handled in Object Search. Do nothing for SMS"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3

    .line 60
    :cond_1
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    .line 61
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "peekDownloadQueue PDU"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 63
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getObjectIdPartIdFromMmsBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    .line 64
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 65
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getPayloadPartUrlFromMmsBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/util/List;

    move-result-object v3

    .line 66
    .local v3, "payloadUrls":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .line 68
    .local v4, "objId":Ljava/lang/String;
    if-eqz v3, :cond_3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 69
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 70
    .local v6, "partUrl":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v8, "peekDownloadQueue PDU Payload Part"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .end local v6    # "partUrl":Ljava/lang/String;
    goto :goto_0

    :cond_2
    goto :goto_1

    .line 75
    :cond_3
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 76
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "peekDownloadQueue PDU Object"

    invoke-static {v1, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    new-instance v1, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualObject;

    invoke-direct {v1, p0, v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualObject;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    return-object v1

    .line 80
    :cond_4
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v6, "peekDownloadQueue PDU invalid data"

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v3    # "payloadUrls":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "objId":Ljava/lang/String;
    :goto_1
    goto/16 :goto_3

    :cond_5
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x6

    if-ne v2, v3, :cond_7

    .line 83
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v3, "peekDownloadQueue part"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getPayloadPartUrlFromMmsPartUsingPartBufferId(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;

    move-result-object v2

    .line 87
    .local v2, "payloadUrl":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 88
    nop

    .line 89
    invoke-static {p0, v2, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;

    move-result-object v1

    .line 88
    return-object v1

    .line 91
    :cond_6
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "peekDownloadQueue Part invalid data"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .end local v2    # "payloadUrl":Ljava/lang/String;
    goto/16 :goto_3

    :cond_7
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_e

    .line 94
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "setMsgDownloadQueue RCS"

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 96
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getObjectIdPartIdFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    .line 97
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    const/4 v4, 0x0

    .line 98
    .local v4, "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    iget-boolean v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mIsFTThumbnailDownload:Z

    if-eqz v5, :cond_8

    .line 99
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 100
    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getPayloadPartandAllPayloadUrlFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v3

    .line 101
    .end local v4    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .local v3, "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mIsFTThumbnailDownload:Z

    goto :goto_2

    .line 103
    .end local v3    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_8
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getAllPayloadUrlFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v4

    .line 105
    iget-boolean v5, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mIsFTThumbnail:Z

    if-eqz v5, :cond_9

    .line 106
    iput-boolean v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mIsFTThumbnailDownload:Z

    .line 108
    :cond_9
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "param.mPayloadThumbnailUrl : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mPayloadThumbnailUrl:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", mIsFTThumbnailDownload = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v6, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mIsFTThumbnailDownload:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v3, v4

    .line 111
    .end local v4    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v3    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    :goto_2
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    .line 112
    .local v4, "payloadpartUrl":Ljava/lang/String;
    iget-object v5, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .line 113
    .local v5, "payloadUrl":Ljava/lang/String;
    iget-object v6, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .line 114
    .local v6, "objId":Ljava/lang/String;
    iget-boolean v7, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mIsFTThumbnailDownload:Z

    if-eqz v7, :cond_a

    .line 115
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v7, "download payload part thumbnail"

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object v1, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mPayloadThumbnailUrl:Ljava/lang/String;

    .line 117
    invoke-static {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;

    move-result-object v1

    .line 116
    return-object v1

    .line 118
    :cond_a
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 119
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v7, "download payload part"

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    nop

    .line 121
    invoke-static {p0, v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualPayLoad;

    move-result-object v1

    .line 120
    return-object v1

    .line 122
    :cond_b
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_c

    .line 123
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v7, "download all payload"

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-static {p0, v5, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;

    move-result-object v1

    return-object v1

    .line 125
    :cond_c
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 126
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v7, "download object"

    invoke-static {v1, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    new-instance v1, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualObject;

    invoke-direct {v1, p0, v6, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetIndividualObject;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    return-object v1

    .line 130
    :cond_d
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v8, "setWorkingQueue RCS invalid data"

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/util/List<Ljava/lang/String;>;>;"
    .end local v3    # "pairpayload":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v4    # "payloadpartUrl":Ljava/lang/String;
    .end local v5    # "payloadUrl":Ljava/lang/String;
    .end local v6    # "objId":Ljava/lang/String;
    goto :goto_3

    :cond_e
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0xd

    if-ne v2, v3, :cond_f

    .line 133
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v3, "handled in Object Search. Do nothing for IMDN"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 134
    :cond_f
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_10

    .line 135
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v3, "Call log already handled in object search"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 136
    :cond_10
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0x11

    if-ne v2, v3, :cond_11

    .line 137
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 138
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getVVMpayLoadUrlFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;

    move-result-object v1

    .line 141
    .local v1, "payloadUrl":Ljava/lang/String;
    nop

    .line 142
    invoke-static {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;

    move-result-object v2

    .line 143
    .local v2, "httpParam":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    return-object v2

    .line 144
    .end local v1    # "payloadUrl":Ljava/lang/String;
    .end local v2    # "httpParam":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    :cond_11
    iget v2, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0x15

    if-ne v2, v3, :cond_12

    .line 145
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    .line 146
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFaxpayLoadUrlFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;

    move-result-object v1

    .line 149
    .restart local v1    # "payloadUrl":Ljava/lang/String;
    nop

    .line 150
    invoke-static {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;->buildFromPayloadUrl(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Ljava/lang/String;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageGetAllPayloads;

    move-result-object v2

    .line 151
    .restart local v2    # "httpParam":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    return-object v2

    .line 154
    .end local v1    # "payloadUrl":Ljava/lang/String;
    .end local v2    # "httpParam":Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    :cond_12
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v3, "illegal message type from buffer DB"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    :goto_3
    return-object v1
.end method

.method protected peekUploadQueue()Lcom/sec/internal/ims/util/httpclient/HttpRequestParams;
    .locals 7

    .line 161
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mWorkingUploadQueue:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 162
    .local v0, "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "peekUploadQueue: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 164
    return-object v1

    .line 167
    :cond_0
    const/4 v2, 0x0

    .line 169
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v4, 0x3

    const/16 v5, 0xd

    if-ne v3, v4, :cond_1

    .line 170
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "setMsgUploadQueue SMS"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getSmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    goto :goto_0

    .line 172
    :cond_1
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v4, 0x4

    if-ne v3, v4, :cond_2

    .line 173
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "setMsgUploadQueue pdu"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 174
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getMmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    goto :goto_0

    .line 175
    :cond_2
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3

    .line 176
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "setMsgUploadQueue RCS"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 177
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getRCSObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    goto :goto_0

    .line 178
    :cond_3
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v3, v5, :cond_4

    .line 179
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v4, "setMsgUploadQueue imdn"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBufferDBTranslation:Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getImdnObjectPair(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;

    move-result-object v2

    goto :goto_0

    .line 182
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "illegal message type from buffer DB : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    :goto_0
    if-eqz v2, :cond_8

    .line 187
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v3, v5, :cond_5

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-nez v3, :cond_5

    .line 189
    return-object v1

    .line 190
    :cond_5
    iget v3, v0, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-eq v3, v5, :cond_7

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v3, :cond_6

    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v3, :cond_7

    .line 192
    :cond_6
    return-object v1

    .line 195
    :cond_7
    new-instance v1, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;

    invoke-direct {v1, v2, v0}, Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;-><init>(Landroid/util/Pair;Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    .line 196
    .local v1, "uploadparam":Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;
    new-instance v3, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;

    invoke-direct {v3, p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/CloudMessageCreateAllObjects;-><init>(Lcom/sec/internal/ims/cmstore/interfaces/IAPICallFlowListener;Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;)V

    return-object v3

    .line 199
    .end local v1    # "uploadparam":Lcom/sec/internal/ims/cmstore/params/ParamObjectUpload;
    :cond_8
    return-object v1
.end method

.method protected setBulkUploadQueue(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;)V
    .locals 4
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;

    .line 253
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "setBulkUploadQueue: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 255
    iget-object v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParamList;->mChangelst:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 256
    .local v1, "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    if-nez v1, :cond_0

    .line 257
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->TAG:Ljava/lang/String;

    const-string v3, "BufferDBChangeParam is Null."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    goto :goto_0

    .line 261
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->mBulkUploadQueue:Ljava/util/Queue;

    invoke-interface {v2, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 262
    .end local v1    # "changeParam":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    goto :goto_0

    .line 263
    :cond_1
    return-void
.end method

.method protected setWorkingQueue(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;)V
    .locals 1
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .param p2, "syncoperation"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;

    .line 44
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;->DOWNLOAD:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 45
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->setDownloadQueueInternal(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    goto :goto_0

    .line 46
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;->UPLOAD:Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;

    invoke-virtual {v0, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/BaseSyncHandler$SyncOperation;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 47
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/MessageSyncHandler;->setUploadQueueInternal(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)V

    .line 49
    :cond_1
    :goto_0
    return-void
.end method
