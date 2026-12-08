.class public Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
.super Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;
.source "RcsQueryBuilder.java"


# static fields
.field private static final EXCEPTION_CONTENT_TYPE:Ljava/lang/String; = "APPLICATION/VND.GSMA.BOTSUGGESTION.V1.0+JSON"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 188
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

    .line 53
    const-class v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "callbackapp"    # Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;

    .line 59
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/QueryBuilderBase;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/cmstore/interfaces/IBufferDBEventListener;)V

    .line 60
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    new-instance v0, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-direct {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    .line 62
    return-void
.end method

.method private getValidPayload([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 5
    .param p1, "parts"    # [Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    .param p2, "exceptionCt"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;",
            ">;"
        }
    .end annotation

    .line 1073
    if-nez p1, :cond_0

    .line 1074
    const/4 v0, 0x0

    return-object v0

    .line 1076
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1077
    .local v0, "payloadPartInfoList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 1078
    .local v3, "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    if-eqz v3, :cond_1

    iget-object v4, v3, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    .line 1079
    invoke-virtual {v4}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1080
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1077
    .end local v3    # "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1083
    :cond_2
    return-object v0
.end method

.method private removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;
    .locals 2
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 1220
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "removeExtensionColumns: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1221
    const-string v0, "correlation_id"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1222
    const-string v0, "correlation_tag"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1223
    const-string/jumbo v0, "res_url"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1224
    const-string/jumbo v0, "parentfolder"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1225
    const-string/jumbo v0, "payloadurl"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1226
    const-string/jumbo v0, "payloadpartThumb"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1227
    const-string/jumbo v0, "payloadpartThumb_filename"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1228
    const-string/jumbo v0, "payloadpartFull"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1229
    const-string/jumbo v0, "payloadencoding"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1230
    const-string v0, "flagresourceurl"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1231
    const-string/jumbo v0, "path"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1232
    const-string/jumbo v0, "parentfolderpath"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1233
    const-string v0, "lastmodseq"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1234
    const-string/jumbo v0, "syncaction"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1235
    const-string/jumbo v0, "syncdirection"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1236
    const-string v0, "linenum"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 1237
    return-object p1
.end method

.method private updateBufferDbChatIdFromRcsDb(Ljava/lang/String;I)Ljava/lang/String;
    .locals 4
    .param p1, "bufferChatId"    # Ljava/lang/String;
    .param p2, "sessionId"    # I

    .line 580
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateBufferDbChatIdFromRcsDb, bufferChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " sessionId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 582
    const/4 v0, 0x1

    if-ge p2, v0, :cond_0

    .line 583
    return-object p1

    .line 585
    :cond_0
    const/4 v0, 0x0

    .line 586
    .local v0, "chatId":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->querySessionUsingId(I)Landroid/database/Cursor;

    move-result-object v1

    .local v1, "cursorSession":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 587
    if-eqz v1, :cond_1

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 588
    const-string v3, "chat_id"

    .line 589
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 588
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v3

    goto :goto_0

    .line 586
    :catchall_0
    move-exception v2

    .end local v0    # "chatId":Ljava/lang/String;
    .end local v1    # "cursorSession":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .end local p1    # "bufferChatId":Ljava/lang/String;
    .end local p2    # "sessionId":I
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 591
    .restart local v0    # "chatId":Ljava/lang/String;
    .restart local v1    # "cursorSession":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .restart local p1    # "bufferChatId":Ljava/lang/String;
    .restart local p2    # "sessionId":I
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 592
    .end local v1    # "cursorSession":Landroid/database/Cursor;
    :cond_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz v0, :cond_3

    .line 593
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateChatId(Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    return-object v0

    .line 596
    :cond_3
    return-object p1
.end method

.method private updateChatId(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7
    .param p1, "old"    # Ljava/lang/String;
    .param p2, "newId"    # Ljava/lang/String;

    .line 601
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " chatid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 603
    .local v0, "cvsession":Landroid/content/ContentValues;
    const-string v1, "chat_id"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    const-string v2, "chat_id=?"

    .line 605
    .local v2, "selectionSession":Ljava/lang/String;
    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    .line 606
    .local v4, "selectionArgssession":[Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v6, v0, v2, v4}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSSessionTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 608
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 609
    .local v6, "cvparticipants":Landroid/content/ContentValues;
    invoke-virtual {v6, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 610
    const-string v1, "chat_id=?"

    .line 611
    .local v1, "selectionparticipants":Ljava/lang/String;
    new-array v3, v3, [Ljava/lang/String;

    aput-object p1, v3, v5

    .line 612
    .local v3, "selectionArgspart":[Ljava/lang/String;
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v5, v6, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSParticipantsTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 614
    return-void
.end method


# virtual methods
.method public deleteParticipantsFromBufferDb(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "chatid"    # Ljava/lang/String;

    .line 257
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteParticipantsFromBufferDb(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", chatid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    const-string/jumbo v0, "uri=? AND chat_id=?"

    .line 259
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    .line 260
    .local v2, "selectionArgs":[Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v3, v1, v0, v2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public deleteParticipantsUsingRowId(J)I
    .locals 3
    .param p1, "_id"    # J

    .line 252
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteParticipantsUsingRowId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->deleteParticipantsUsingRowId(J)I

    move-result v0

    return v0
.end method

.method public deleteRCSBufferDBwithResUrl(Ljava/lang/String;)I
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 1325
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteRCSBufferDBwithResUrl: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->deleteTablewithResUrl(ILjava/lang/String;)I

    move-result v0

    return v0
.end method

.method public deleteRCSMessageDb(I)I
    .locals 3
    .param p1, "_id"    # I

    .line 1261
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteRCSMessageDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1262
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->deleteRCSDBmessageUsingId(I)I

    move-result v0

    return v0
.end method

.method public handlePayloadParts([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 13
    .param p1, "parts"    # [Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    .param p2, "contenttype"    # Ljava/lang/String;

    .line 1087
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handlePayloadParts: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1088
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1089
    .local v0, "cv":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 1090
    .local v1, "filepath":Ljava/lang/String;
    if-nez p1, :cond_0

    .line 1091
    return-object v0

    .line 1093
    :cond_0
    const-string/jumbo v2, "start"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string/jumbo v3, "payloadpartFull"

    const-string/jumbo v4, "payloadencoding"

    const-string v5, "file_name"

    const-string v6, "content_type"

    const/4 v7, 0x0

    if-eqz v2, :cond_6

    .line 1095
    array-length v2, p1

    move-object v8, v1

    move v1, v7

    .end local v1    # "filepath":Ljava/lang/String;
    .local v8, "filepath":Ljava/lang/String;
    :goto_0
    if-ge v1, v2, :cond_5

    aget-object v9, p1, v1

    .line 1096
    .local v9, "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentId:Ljava/lang/String;

    const/4 v11, 0x0

    if-eqz v10, :cond_2

    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentEncoding:Ljava/lang/String;

    if-eqz v10, :cond_2

    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentId:Ljava/lang/String;

    .line 1098
    invoke-virtual {p2, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentEncoding:Ljava/lang/String;

    .line 1099
    const-string v12, "base64"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    .line 1101
    :try_start_0
    const-string/jumbo v10, "payloadpartThumb"

    .line 1102
    iget-object v12, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    if-eqz v12, :cond_1

    iget-object v11, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v11}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1101
    :cond_1
    invoke-virtual {v0, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1103
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->content:Ljava/lang/String;

    invoke-static {v10, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v10

    .line 1104
    .local v10, "decodedthumbnail":[B
    iget-object v11, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    .line 1105
    invoke-virtual {p0, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1104
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1106
    .local v11, "filename":Ljava/lang/String;
    iget-object v12, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    invoke-static {v12, v11, v7}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v12

    move-object v8, v12

    .line 1107
    invoke-static {v10, v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V

    .line 1108
    iget-object v12, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v0, v6, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1109
    const-string/jumbo v12, "thumbnail_path"

    invoke-virtual {v0, v12, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1110
    invoke-virtual {v0, v5, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1123
    .end local v10    # "decodedthumbnail":[B
    .end local v11    # "filename":Ljava/lang/String;
    goto/16 :goto_1

    .line 1115
    :catch_0
    move-exception v1

    .line 1120
    .local v1, "e0":Ljava/lang/NullPointerException;
    sget-object v2, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nullpointer: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 1122
    return-object v0

    .line 1111
    .end local v1    # "e0":Ljava/lang/NullPointerException;
    :catch_1
    move-exception v1

    .line 1112
    .local v1, "e":Ljava/io/IOException;
    sget-object v2, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IOException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1113
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 1114
    return-object v0

    .line 1124
    .end local v1    # "e":Ljava/io/IOException;
    :cond_2
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    if-eqz v10, :cond_4

    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    .line 1125
    invoke-virtual {p0, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->isContentTypeDefined(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 1126
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentEncoding:Ljava/lang/String;

    .line 1127
    invoke-virtual {p0, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->translatePayloadEncoding(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1126
    invoke-virtual {v0, v4, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1128
    nop

    .line 1129
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    if-eqz v10, :cond_3

    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1128
    :cond_3
    invoke-virtual {v0, v3, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1130
    iget-object v10, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {p0, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1131
    .local v10, "filename":Ljava/lang/String;
    iget-object v11, v9, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v0, v6, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1132
    invoke-virtual {v0, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1095
    .end local v9    # "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    .end local v10    # "filename":Ljava/lang/String;
    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_5
    move-object v1, v8

    goto :goto_3

    .line 1136
    .end local v8    # "filepath":Ljava/lang/String;
    .local v1, "filepath":Ljava/lang/String;
    :cond_6
    array-length v2, p1

    :goto_2
    if-ge v7, v2, :cond_8

    aget-object v8, p1, v7

    .line 1137
    .local v8, "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    iget-object v9, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->isContentTypeDefined(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 1138
    iget-object v9, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentEncoding:Ljava/lang/String;

    .line 1139
    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->translatePayloadEncoding(Ljava/lang/String;)Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->getId()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 1138
    invoke-virtual {v0, v4, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1140
    iget-object v9, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v9}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v3, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1141
    iget-object v9, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1142
    .local v9, "filename":Ljava/lang/String;
    iget-object v10, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v0, v6, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1143
    invoke-virtual {v0, v5, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1136
    .end local v8    # "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    .end local v9    # "filename":Ljava/lang/String;
    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 1147
    :cond_8
    :goto_3
    return-object v0
.end method

.method public handlePayloadWithThumbnail(Ljava/util/ArrayList;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Landroid/content/ContentValues;
    .locals 16
    .param p2, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;",
            ">;",
            "Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;",
            ")",
            "Landroid/content/ContentValues;"
        }
    .end annotation

    .line 1151
    .local p1, "parts":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "handlePayloadWithThumbnail"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1152
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1153
    .local v0, "cv":Landroid/content/ContentValues;
    const/4 v1, 0x0

    .line 1154
    .local v1, "filepath":Ljava/lang/String;
    if-nez p1, :cond_0

    .line 1155
    return-object v0

    .line 1157
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-string v3, "content_type"

    const-string v4, ";"

    const-string v5, "file_size"

    const-string/jumbo v6, "payloadpartFull"

    const-string v7, "file_name"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-le v2, v8, :cond_8

    .line 1159
    const/4 v2, 0x0

    .line 1160
    .local v2, "fileIconCId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    .line 1161
    .local v11, "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->fileIcon:Ljava/net/URI;

    if-eqz v12, :cond_3

    .line 1164
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->fileIcon:Ljava/net/URI;

    invoke-virtual {v12}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1165
    const-string v12, ":"

    invoke-virtual {v2, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 1166
    .local v12, "splitFileIconCId":[Ljava/lang/String;
    if-eqz v12, :cond_1

    array-length v13, v12

    if-le v13, v8, :cond_1

    .line 1167
    aget-object v2, v12, v8

    .line 1169
    :cond_1
    sget-object v13, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "fileIconCId : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1170
    iget-object v13, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v13}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v6, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1172
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1173
    nop

    .line 1174
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFileName(Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;)Ljava/lang/String;

    move-result-object v13

    .line 1173
    invoke-virtual {v0, v7, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1176
    :cond_2
    nop

    .line 1177
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateLocation(Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;)Ljava/lang/String;

    move-result-object v13

    .line 1176
    invoke-virtual {v0, v7, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1179
    :goto_1
    iget-wide v13, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->size:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v0, v5, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1180
    iget-object v13, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 1181
    .local v13, "contentTypeList":[Ljava/lang/String;
    aget-object v14, v13, v9

    invoke-virtual {v0, v3, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1182
    .end local v12    # "splitFileIconCId":[Ljava/lang/String;
    .end local v13    # "contentTypeList":[Ljava/lang/String;
    goto :goto_3

    .line 1184
    :cond_3
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentId:Ljava/lang/String;

    if-eqz v12, :cond_6

    if-eqz v2, :cond_6

    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentId:Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 1185
    nop

    .line 1186
    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    if-eqz v12, :cond_4

    iget-object v12, v11, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v12}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    :cond_4
    const/4 v12, 0x0

    .line 1185
    :goto_2
    const-string/jumbo v13, "payloadpartThumb"

    invoke-virtual {v0, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1187
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v12

    const-string/jumbo v13, "payloadpartThumb_filename"

    if-eqz v12, :cond_5

    .line 1188
    nop

    .line 1189
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFileName(Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;)Ljava/lang/String;

    move-result-object v12

    .line 1188
    invoke-virtual {v0, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 1191
    :cond_5
    nop

    .line 1192
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateLocation(Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;)Ljava/lang/String;

    move-result-object v12

    .line 1191
    invoke-virtual {v0, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1196
    .end local v11    # "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    :cond_6
    :goto_3
    goto/16 :goto_0

    .line 1197
    .end local v2    # "fileIconCId":Ljava/lang/String;
    :cond_7
    move-object/from16 v11, p2

    goto :goto_5

    .line 1198
    :cond_8
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    .line 1199
    .local v8, "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    iget-object v10, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->href:Ljava/net/URL;

    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v6, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1201
    nop

    .line 1202
    invoke-static {v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateLocation(Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;)Ljava/lang/String;

    move-result-object v10

    .line 1201
    invoke-virtual {v0, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1203
    iget-wide v10, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->size:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v0, v5, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1204
    iget-object v10, v8, Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;->contentType:Ljava/lang/String;

    invoke-virtual {v10, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    .line 1205
    .local v10, "contentTypeList":[Ljava/lang/String;
    aget-object v11, v10, v9

    invoke-virtual {v0, v3, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1206
    move-object/from16 v11, p2

    iget v12, v11, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v13, 0xe

    if-ne v12, v13, :cond_9

    .line 1207
    aget-object v12, v10, v9

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 1208
    .local v12, "item0":Ljava/lang/String;
    sget-object v13, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "item0:"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1209
    const-string/jumbo v13, "text/plain"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 1210
    sget-object v13, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v14, "this message should be large message, not fileTransfer"

    invoke-static {v13, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1211
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "is_filetransfer"

    invoke-virtual {v0, v14, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1214
    .end local v8    # "part":Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;
    .end local v10    # "contentTypeList":[Ljava/lang/String;
    .end local v12    # "item0":Ljava/lang/String;
    :cond_9
    goto :goto_4

    .line 1198
    :cond_a
    move-object/from16 v11, p2

    .line 1216
    :goto_5
    return-object v0
.end method

.method public insertAllToRCSSessionBufferDB(Landroid/database/Cursor;)V
    .locals 13
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 331
    nop

    .line 332
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/CursorContentValueTranslator;->convertRCSSessiontoCV(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v0

    .line 333
    .local v0, "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    if-nez v0, :cond_0

    .line 334
    return-void

    .line 336
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertToRCSBufferDB session size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 337
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v1

    .line 338
    .local v1, "ownNumber":Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 339
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ContentValues;

    .line 340
    .local v3, "cv":Landroid/content/ContentValues;
    const-string/jumbo v4, "preferred_uri"

    invoke-virtual {v3, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 341
    .local v4, "line":Ljava/lang/String;
    if-nez v4, :cond_1

    .line 342
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v4

    .line 344
    :cond_1
    const-string v5, "chat_id"

    invoke-virtual {v3, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 345
    .local v5, "chatId":Ljava/lang/String;
    const-string v6, "linenum"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    const-string/jumbo v6, "own_sim_imsi"

    invoke-virtual {v3, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/ims/cmstore/utils/Util;->getNormalizedTelUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 347
    .local v6, "telUri":Lcom/sec/ims/util/ImsUri;
    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_2

    .line 348
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v7

    .line 349
    .local v7, "newConversationId":Ljava/lang/String;
    const-string v8, "conversation_id"

    invoke-virtual {v3, v8, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    sget-object v8, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "new conv id===="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 352
    .end local v7    # "newConversationId":Ljava/lang/String;
    :cond_2
    const/16 v7, 0xa

    invoke-virtual {p0, v7, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v7

    .line 354
    .local v7, "row":J
    sget-object v9, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "insertToRCSBufferDB: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 355
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 356
    .local v9, "csPart":Landroid/database/Cursor;
    if-eqz v9, :cond_3

    :try_start_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 357
    invoke-virtual {p0, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertToRCSParticipantsBufferDB(Landroid/database/Cursor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 355
    :catchall_0
    move-exception v10

    .end local v0    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .end local v1    # "ownNumber":Ljava/lang/String;
    .end local v2    # "i":I
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v4    # "line":Ljava/lang/String;
    .end local v5    # "chatId":Ljava/lang/String;
    .end local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "row":J
    .end local v9    # "csPart":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_1
    throw v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 359
    .restart local v0    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .restart local v1    # "ownNumber":Ljava/lang/String;
    .restart local v2    # "i":I
    .restart local v3    # "cv":Landroid/content/ContentValues;
    .restart local v4    # "line":Ljava/lang/String;
    .restart local v5    # "chatId":Ljava/lang/String;
    .restart local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "row":J
    .restart local v9    # "csPart":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_1
    move-exception v11

    invoke-static {v10, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v11

    :cond_3
    :goto_1
    const/4 v10, 0x0

    if-eqz v9, :cond_4

    invoke-static {v10, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 361
    .end local v9    # "csPart":Landroid/database/Cursor;
    :cond_4
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    .line 362
    .local v9, "cvFlags":Landroid/content/ContentValues;
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 363
    invoke-virtual {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 362
    const-string/jumbo v12, "syncdirection"

    invoke-virtual {v9, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 364
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 365
    invoke-virtual {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 364
    const-string/jumbo v12, "syncaction"

    invoke-virtual {v9, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 366
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryIMFTUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 367
    .local v11, "csMsg":Landroid/database/Cursor;
    if-eqz v11, :cond_5

    :try_start_2
    invoke-interface {v11}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v12

    if-eqz v12, :cond_5

    .line 368
    invoke-virtual {p0, v11, v4, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertToRCSMessagesBufferDB(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 366
    :catchall_2
    move-exception v10

    .end local v0    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .end local v1    # "ownNumber":Ljava/lang/String;
    .end local v2    # "i":I
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v4    # "line":Ljava/lang/String;
    .end local v5    # "chatId":Ljava/lang/String;
    .end local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "row":J
    .end local v9    # "cvFlags":Landroid/content/ContentValues;
    .end local v11    # "csMsg":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_3
    throw v10
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 370
    .restart local v0    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .restart local v1    # "ownNumber":Ljava/lang/String;
    .restart local v2    # "i":I
    .restart local v3    # "cv":Landroid/content/ContentValues;
    .restart local v4    # "line":Ljava/lang/String;
    .restart local v5    # "chatId":Ljava/lang/String;
    .restart local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "row":J
    .restart local v9    # "cvFlags":Landroid/content/ContentValues;
    .restart local v11    # "csMsg":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_3
    move-exception v12

    invoke-static {v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v12

    :cond_5
    :goto_2
    if-eqz v11, :cond_6

    invoke-static {v10, v11}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 338
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v4    # "line":Ljava/lang/String;
    .end local v5    # "chatId":Ljava/lang/String;
    .end local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .end local v7    # "row":J
    .end local v9    # "cvFlags":Landroid/content/ContentValues;
    .end local v11    # "csMsg":Landroid/database/Cursor;
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 372
    .end local v2    # "i":I
    :cond_7
    return-void
.end method

.method public insertNewParticipantToBufferDB(Ljava/util/Set;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 6
    .param p2, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 635
    .local p1, "participantsInObject":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertNewParticipantToBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " chatid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 637
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 638
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 639
    .local v3, "cv":Landroid/content/ContentValues;
    const-string v4, "chat_id"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 640
    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "type"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 641
    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 642
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 641
    const-string/jumbo v5, "status"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 643
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "uri"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    const/4 v4, 0x2

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    .line 645
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 646
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "cv":Landroid/content/ContentValues;
    goto :goto_0

    .line 647
    :cond_0
    return-object v0
.end method

.method public insertParticipantsBufferDb(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;)V
    .locals 3
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "chatId"    # Ljava/lang/String;

    .line 297
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertParticipantsBufferDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSParticipantToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;)Ljava/util/ArrayList;

    .line 299
    return-void
.end method

.method public insertRCSMessageDbfromBufferDB(JLandroid/content/ContentValues;)V
    .locals 9
    .param p1, "rowid"    # J
    .param p3, "cvinsert"    # Landroid/content/ContentValues;

    .line 1241
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertRCSMessageDbfromBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1242
    invoke-direct {p0, p3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1244
    .local v0, "cv":Landroid/content/ContentValues;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->insertMessageFromBufferDb(Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    .line 1245
    .local v1, "messageUri":Landroid/net/Uri;
    if-eqz v1, :cond_0

    .line 1246
    sget-object v2, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "insert RCS message into ImProvider result: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1247
    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1246
    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1248
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v2

    .line 1249
    .local v2, "lastsegment":Ljava/lang/String;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 1250
    .local v3, "cvupdate":Landroid/content/ContentValues;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1251
    .local v4, "message_id":I
    if-lez v4, :cond_0

    .line 1252
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "_id"

    invoke-virtual {v3, v6, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1253
    const-string v5, "_bufferdbid=?"

    .line 1254
    .local v5, "selection":Ljava/lang/String;
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    .line 1255
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v7, v3, v5, v6}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1258
    .end local v2    # "lastsegment":Ljava/lang/String;
    .end local v3    # "cvupdate":Landroid/content/ContentValues;
    .end local v4    # "message_id":I
    .end local v5    # "selection":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    :cond_0
    return-void
.end method

.method public insertRCSMessageToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;Z)Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    .locals 17
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "chatId"    # Ljava/lang/String;
    .param p3, "isInitialSync"    # Z

    .line 825
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "insertRCSMessageToBufferDBUsingObject: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " chatid: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " isInitialSync: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    const/4 v5, 0x0

    .line 828
    .local v5, "isConvertedFromChatToFt":Z
    new-instance v0, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;

    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-direct {v0, v7, v8}, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;-><init>(Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;)V

    move-object v7, v0

    .line 830
    .local v7, "resultParam":Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;
    const-wide/16 v8, -0x1

    iput-wide v8, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    .line 831
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v8, v0

    .line 832
    .local v8, "cv":Landroid/content/ContentValues;
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    move-object v9, v0

    .line 833
    .local v9, "cvPayload":Landroid/content/ContentValues;
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    if-eqz v0, :cond_21

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    if-nez v0, :cond_0

    goto/16 :goto_e

    .line 838
    :cond_0
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    if-eqz v0, :cond_1

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v0, v0

    if-gtz v0, :cond_1

    .line 839
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v6, "insertRCSMessageToBufferDBUsingObject, invalid payloadPart"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 840
    return-object v7

    .line 842
    :cond_1
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    const-string v10, "correlation_id"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 843
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationTag:Ljava/lang/String;

    const-string v10, "correlation_tag"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 844
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    const-string v10, "lastmodseq"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 845
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 846
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 845
    const-string/jumbo v10, "res_url"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 848
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 847
    const-string/jumbo v10, "parentfolder"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 849
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadURL:Ljava/net/URL;

    if-eqz v0, :cond_2

    .line 850
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v10, "payloadurl"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 852
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isNmsEventHasMessageDetail()Z

    move-result v0

    if-nez v0, :cond_3

    .line 853
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 854
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v10, "path"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 857
    :cond_3
    iget v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v10, 0xc

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-ne v0, v10, :cond_4

    move v0, v12

    goto :goto_0

    :cond_4
    move v0, v11

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v10, "is_filetransfer"

    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 858
    iget v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v13, 0xe

    if-ne v0, v13, :cond_7

    .line 859
    nop

    .line 860
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadURL:Ljava/net/URL;

    if-nez v0, :cond_6

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    if-eqz v0, :cond_5

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v0, v0

    if-lez v0, :cond_5

    goto :goto_1

    :cond_5
    move v0, v11

    goto :goto_2

    :cond_6
    :goto_1
    move v0, v12

    :goto_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 859
    invoke-virtual {v8, v10, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 862
    :cond_7
    nop

    .line 863
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    const-string v10, "IN"

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    goto :goto_3

    .line 864
    :cond_8
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    .line 863
    :goto_3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 862
    const-string v14, "direction"

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 865
    const-string v0, "chat_id"

    invoke-virtual {v8, v0, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 866
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    invoke-virtual {v10, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string/jumbo v14, "remote_uri"

    if-eqz v0, :cond_9

    .line 867
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->FROM:Ljava/lang/String;

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 869
    :cond_9
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TO:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v12, :cond_a

    .line 870
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TO:Ljava/util/ArrayList;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    :cond_a
    :goto_4
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->MULTIPARTCONTENTTYPE:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v14, "content_type"

    if-nez v0, :cond_b

    .line 874
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->MULTIPARTCONTENTTYPE:Ljava/lang/String;

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 875
    :cond_b
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 876
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 878
    :cond_c
    :goto_5
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    .line 879
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    .line 880
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->isContentTypeDefined(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 881
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 882
    .local v15, "fileextension":Ljava/lang/String;
    const-string/jumbo v0, "txt"

    invoke-virtual {v0, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 883
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v14, "no change, just save as txt"

    invoke-static {v0, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 885
    :cond_d
    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 887
    .local v13, "filename":Ljava/lang/String;
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    invoke-static {v0, v13, v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateUniqueFilePath(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 888
    .local v0, "filePath":Ljava/lang/String;
    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->getBytes()[B

    move-result-object v11

    invoke-static {v11, v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->saveFiletoPath([BLjava/lang/String;)V

    .line 889
    sget-object v11, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v12, "save txt as file"

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 890
    const-string v11, "file_name"

    invoke-virtual {v8, v11, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 891
    const-string v11, "file_path"

    invoke-virtual {v8, v11, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    const-string v11, "file_size"

    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v8, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 893
    const-string v11, "bytes_transf"

    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v8, v11, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 895
    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v8, v14, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 896
    const/4 v5, 0x1

    .line 900
    .end local v0    # "filePath":Ljava/lang/String;
    goto :goto_6

    .line 897
    :catch_0
    move-exception v0

    .line 899
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 903
    .end local v0    # "e":Ljava/io/IOException;
    .end local v13    # "filename":Ljava/lang/String;
    .end local v15    # "fileextension":Ljava/lang/String;
    :cond_e
    :goto_6
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getDateFromDateString(Ljava/lang/String;)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v11, "inserted_timestamp"

    invoke-virtual {v8, v11, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 904
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    const-string v11, "body"

    invoke-virtual {v8, v11, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 905
    sget-object v0, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    sget-object v12, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-static {v0, v12}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/im/NotificationStatus;->encode(Ljava/util/Set;)I

    move-result v0

    .line 907
    .local v0, "disposition":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "notification_disposition_mask"

    invoke-virtual {v8, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 908
    sget-object v12, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "notification_status"

    invoke-virtual {v8, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 909
    sget-object v12, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "disposition_notification_status"

    invoke-virtual {v8, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 910
    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getDateFromDateString(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const-string/jumbo v13, "sent_timestamp"

    invoke-virtual {v8, v13, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 911
    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    const-string v12, "ft_status"

    const-string/jumbo v13, "status"

    if-eqz v10, :cond_10

    .line 912
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    invoke-virtual {v1, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getDateFromDateString(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const-string v14, "delivered_timestamp"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 913
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlagList:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-virtual {v1, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getIfSeenValueUsingFlag(Lcom/sec/internal/omanetapi/nms/data/FlagList;)I

    move-result v10

    const/4 v14, 0x1

    if-ne v10, v14, :cond_f

    .line 914
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v14, "insertRCSMessage is read: "

    invoke-static {v10, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v13, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 916
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_7

    .line 918
    :cond_f
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v14, "insertRCSMessage is UN read: "

    invoke-static {v10, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v13, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 920
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_7

    .line 923
    :cond_10
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v13, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 924
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 926
    :goto_7
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    const-string/jumbo v12, "state"

    const-string v13, "message_type"

    if-eqz v10, :cond_11

    .line 927
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v13, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_8

    .line 929
    :cond_11
    const/4 v10, 0x3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v12, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 930
    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 931
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 930
    invoke-virtual {v8, v13, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 933
    :goto_8
    nop

    .line 934
    iget v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mObjectType:I

    const/16 v14, 0xe

    if-ne v10, v14, :cond_12

    const/4 v10, 0x1

    goto :goto_9

    :cond_12
    const/4 v10, 0x0

    :goto_9
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 933
    const-string v14, "message_isslm"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 935
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v14, "not_displayed_counter"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 936
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->correlationId:Ljava/lang/String;

    const-string v14, "imdn_message_id"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 937
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_TO:Ljava/lang/String;

    const-string v14, "imdn_original_to"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 938
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    const-string v14, "conversation_id"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 939
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTRIBUTION_ID:Ljava/lang/String;

    const-string v14, "contribution_id"

    invoke-virtual {v8, v14, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 940
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v10

    invoke-interface {v10}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isThumbNailEnabledForRcsFT()Z

    move-result v10

    if-eqz v10, :cond_13

    .line 941
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "objt.payloadURL : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadURL:Ljava/net/URL;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v10, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    if-eqz v10, :cond_16

    .line 943
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    iget-object v14, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTENT_TYPE:Ljava/lang/String;

    invoke-virtual {v1, v10, v14}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->handlePayloadParts([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v9

    goto :goto_a

    .line 946
    :cond_13
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    if-eqz v10, :cond_16

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v10, v10

    if-lez v10, :cond_16

    .line 947
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 948
    .local v10, "validPayload":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    iget-object v14, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v14, v14

    const/4 v15, 0x1

    if-le v14, v15, :cond_14

    .line 949
    iget-object v14, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    const-string v15, "APPLICATION/VND.GSMA.BOTSUGGESTION.V1.0+JSON"

    invoke-direct {v1, v14, v15}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getValidPayload([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v10

    .line 951
    :cond_14
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-nez v14, :cond_15

    .line 952
    sget-object v14, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v15, "no visible payload!"

    invoke-static {v14, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    iget-object v14, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    const/4 v15, 0x0

    aget-object v14, v14, v15

    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 955
    :cond_15
    invoke-virtual {v1, v10, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->handlePayloadWithThumbnail(Ljava/util/ArrayList;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Landroid/content/ContentValues;

    move-result-object v9

    .line 958
    .end local v10    # "validPayload":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    :cond_16
    :goto_a
    iget-boolean v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsGoforwardSync:Z

    const-string/jumbo v14, "syncdirection"

    const-string/jumbo v15, "syncaction"

    if-eqz v10, :cond_18

    .line 959
    iget-boolean v6, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mReassembled:Z

    if-eqz v6, :cond_17

    .line 960
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v15, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 961
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v14, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 962
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v6, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 963
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v6, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move/from16 v16, v0

    goto/16 :goto_b

    .line 965
    :cond_17
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v15, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 966
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v8, v14, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 967
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v6, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 968
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v6, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    move/from16 v16, v0

    goto/16 :goto_b

    .line 971
    :cond_18
    const-string/jumbo v10, "thumbnail_path"

    invoke-virtual {v9, v10}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_19

    .line 972
    sget-object v6, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v16, v0

    .end local v0    # "disposition":I
    .local v16, "disposition":I
    const-string/jumbo v0, "saves valid thumbnail: from downloaded object: "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 973
    const-string/jumbo v0, "thumbnail_path"

    invoke-virtual {v9, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 972
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 975
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 976
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 977
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 978
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    goto/16 :goto_b

    .line 979
    .end local v16    # "disposition":I
    .restart local v0    # "disposition":I
    :cond_19
    move/from16 v16, v0

    .end local v0    # "disposition":I
    .restart local v16    # "disposition":I
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 980
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 981
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 982
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Deleted:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 983
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    goto/16 :goto_b

    .line 984
    :cond_1a
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mFlag:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 985
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 986
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    if-eqz v0, :cond_1b

    .line 987
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 988
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 989
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 990
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    goto :goto_b

    .line 992
    :cond_1b
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 993
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 994
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 995
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    goto :goto_b

    .line 998
    :cond_1c
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v6, "insertRCSMessageToBufferDBUsingObject: no read flag"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    if-eqz v0, :cond_1d

    .line 1000
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1001
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1002
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Insert:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1003
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    goto :goto_b

    .line 1005
    :cond_1d
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v15, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1006
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v14, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1007
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1008
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Downloading:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v0, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1012
    :goto_b
    if-eqz v5, :cond_1e

    .line 1014
    const/4 v0, 0x0

    iput-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->TEXT_CONTENT:Ljava/lang/String;

    .line 1015
    const-string v0, ""

    invoke-virtual {v8, v11, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1016
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8, v12, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1017
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA:Lcom/sec/internal/ims/im/MessageBase$Type;

    .line 1018
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1017
    invoke-virtual {v8, v13, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1020
    :cond_1e
    iget-object v0, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/cmstore/utils/Util;->getLineTelUriFromObjUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1021
    .local v0, "line":Ljava/lang/String;
    const-string v6, "linenum"

    invoke-virtual {v8, v6, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1022
    invoke-virtual {v8, v9}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1025
    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    const-string/jumbo v10, "phone"

    invoke-virtual {v6, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 1026
    .local v6, "telephony":Landroid/telephony/TelephonyManager;
    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v10

    .line 1027
    .local v10, "simImsi":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "sim imsi : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1028
    const-string/jumbo v11, "sim_imsi"

    invoke-virtual {v8, v11, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1030
    if-nez v4, :cond_20

    iget-boolean v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mIsFromChangedObj:Z

    if-nez v11, :cond_20

    .line 1031
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v11

    invoke-interface {v11}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->alwaysInsertMsgWhenNonExist()Z

    move-result v11

    if-nez v11, :cond_20

    .line 1032
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v11

    invoke-interface {v11}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isSupportAtt72HoursRule()Z

    move-result v11

    if-eqz v11, :cond_1f

    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    .line 1033
    invoke-static {v11}, Lcom/sec/internal/ims/cmstore/utils/Util;->isOver72Hours(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1f

    goto :goto_c

    .line 1040
    :cond_1f
    sget-object v11, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "normal sync insert RCS db: set action as: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v15, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1043
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v11}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v14, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1044
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    iput-object v11, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mAction:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    .line 1045
    sget-object v11, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    iput-object v11, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mDirection:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1046
    const/4 v11, 0x1

    invoke-virtual {v1, v11, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v11

    iput-wide v11, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    goto :goto_d

    .line 1034
    :cond_20
    :goto_c
    sget-object v11, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "initial sync insert RCS db or normal sync from extended changed object: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1036
    const/4 v11, 0x1

    invoke-virtual {v1, v11, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v11

    iput-wide v11, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    .line 1038
    iget-wide v11, v7, Lcom/sec/internal/ims/cmstore/params/ParamSyncFlagsSet;->mBufferId:J

    invoke-virtual {v1, v11, v12, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSMessageDbfromBufferDB(JLandroid/content/ContentValues;)V

    .line 1049
    :goto_d
    return-object v7

    .line 835
    .end local v0    # "line":Ljava/lang/String;
    .end local v6    # "telephony":Landroid/telephony/TelephonyManager;
    .end local v10    # "simImsi":Ljava/lang/String;
    .end local v16    # "disposition":I
    :cond_21
    :goto_e
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v6, "insertRCSMessageToBufferDBUsingObject, invalid OMA param issue"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    return-object v7
.end method

.method public insertRCSNotificationDbfromBufferDB(Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "cvinsert"    # Landroid/content/ContentValues;

    .line 1277
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "insertRCSNotificationDbfromBufferDB"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1278
    const/4 v0, 0x0

    .line 1279
    .local v0, "message_id":I
    if-nez p1, :cond_0

    .line 1280
    sget-object v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v2, "insertRCSNotificationDbfromBufferDB null input"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1281
    return v0

    .line 1283
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v1

    .line 1285
    .local v1, "cv":Landroid/content/ContentValues;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->insertNotificationFromBufferDb(Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    .line 1286
    .local v2, "messageUri":Landroid/net/Uri;
    if-eqz v2, :cond_1

    .line 1287
    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insert RCS notification into ImProvider result: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1288
    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1287
    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1289
    invoke-virtual {v2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v3

    .line 1290
    .local v3, "lastsegment":Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1292
    .end local v3    # "lastsegment":Ljava/lang/String;
    :cond_1
    return v0
.end method

.method public insertRCSParticipantToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 6
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 618
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertRCSParticipantToBufferDBUsingObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " chatid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 619
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 620
    .local v0, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/util/ImsUri;

    .line 621
    .local v2, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 622
    .local v3, "cv":Landroid/content/ContentValues;
    const-string v4, "chat_id"

    invoke-virtual {v3, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 623
    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Type;->REGULAR:Lcom/sec/internal/ims/im/ImParticipant$Type;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string/jumbo v5, "type"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 624
    sget-object v4, Lcom/sec/internal/ims/im/ImParticipant$Status;->ACCEPTED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 625
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 624
    const-string/jumbo v5, "status"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 626
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "uri"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    const/4 v4, 0x2

    invoke-virtual {p0, v4, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    .line 628
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 629
    .end local v2    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "cv":Landroid/content/ContentValues;
    goto :goto_0

    .line 630
    :cond_0
    return-object v0
.end method

.method public insertRCSParticipantsDb(Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 2
    .param p1, "cvInsert"    # Landroid/content/ContentValues;

    .line 286
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "InsertRCSParticipantsDb: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    invoke-virtual {p1}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 289
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->insertParticipantsFromBufferDbToRCSDb(Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 291
    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public insertRCSParticipantsDb(Ljava/util/ArrayList;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentValues;",
            ">;)V"
        }
    .end annotation

    .line 302
    .local p1, "contentValuesList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "InsertRCSParticipantsDb contentValuesList : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 303
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ContentValues;

    .line 304
    .local v1, "cvInsert":Landroid/content/ContentValues;
    invoke-virtual {v1}, Landroid/content/ContentValues;->size()I

    move-result v2

    if-lez v2, :cond_0

    .line 305
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->insertParticipantsFromBufferDbToRCSDb(Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 307
    .end local v1    # "cvInsert":Landroid/content/ContentValues;
    :cond_0
    goto :goto_0

    .line 308
    :cond_1
    return-void
.end method

.method public insertRCSimdnToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)J
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 773
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertRCSimdnToBufferDBUsingObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 774
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 775
    .local v0, "cv":Landroid/content/ContentValues;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->lastModSeq:Ljava/lang/Long;

    const-string v2, "lastmodseq"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 776
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->resourceURL:Ljava/net/URL;

    .line 777
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 776
    const-string/jumbo v2, "res_url"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 778
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->parentFolder:Ljava/net/URL;

    .line 779
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 778
    const-string/jumbo v2, "parentfolder"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 780
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 781
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->decodeUrlFromServer(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    :cond_0
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_MESSAGEID:Ljava/lang/String;

    const-string v2, "imdn_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 784
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncaction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 785
    sget-object v1, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->Done:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v1}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "syncdirection"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 792
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    const-string v2, "IN"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 793
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_ORIGINAL_TO:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getPhoneNum(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 794
    .local v1, "sendUri":Ljava/lang/String;
    const-string/jumbo v2, "sender_uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    .end local v1    # "sendUri":Ljava/lang/String;
    :cond_1
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_STATUS:Ljava/lang/String;

    const-string v2, "displayed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-string/jumbo v2, "status"

    if-eqz v1, :cond_2

    .line 797
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 799
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 801
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v1

    invoke-interface {v1}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isStoreImdnEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 803
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1, v0}, Landroid/content/ContentValues;-><init>(Landroid/content/ContentValues;)V

    .line 804
    .local v1, "tmpCv":Landroid/content/ContentValues;
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSNotificationDbfromBufferDB(Landroid/content/ContentValues;)I

    move-result v2

    .line 805
    .local v2, "message_id":I
    if-lez v2, :cond_3

    .line 806
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "id"

    invoke-virtual {v0, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 809
    .end local v1    # "tmpCv":Landroid/content/ContentValues;
    .end local v2    # "message_id":I
    :cond_3
    const/16 v1, 0xd

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v1

    return-wide v1
.end method

.method public insertSingleSessionToRcsBuffer(Landroid/database/Cursor;)V
    .locals 9
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 375
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "insertSingleSessionToRcsBuffer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    nop

    .line 377
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/CursorContentValueTranslator;->convertRCSSessiontoCV(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v0

    .line 378
    .local v0, "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 379
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    .line 380
    .local v2, "cv":Landroid/content/ContentValues;
    const-string/jumbo v3, "preferred_uri"

    invoke-virtual {v2, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 381
    .local v3, "line":Ljava/lang/String;
    if-nez v3, :cond_0

    .line 382
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v3

    .line 384
    :cond_0
    const-string v4, "linenum"

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    const/16 v4, 0xa

    invoke-virtual {p0, v4, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v4

    .line 387
    .local v4, "row":J
    sget-object v6, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "insertToRCSBufferDB: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "line":Ljava/lang/String;
    .end local v4    # "row":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 389
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method public insertToImdnNotificationBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;)J
    .locals 8
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "cvFlags"    # Landroid/content/ContentValues;

    .line 197
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v1, "insertToImdnNotificationBufferDB()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    const-wide/16 v0, 0x0

    .line 199
    .local v0, "row":J
    sget-object v2, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "we do get something from Notification messages: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 199
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    nop

    .line 202
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/CursorContentValueTranslator;->convertImdnNotificationtoCV(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v2

    .line 203
    .local v2, "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    if-nez v2, :cond_0

    .line 204
    const-wide/16 v3, 0x0

    return-wide v3

    .line 206
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insertToImdnNotificationBufferDB size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 208
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ContentValues;

    .line 209
    .local v4, "cv":Landroid/content/ContentValues;
    nop

    .line 210
    const-string/jumbo v5, "syncdirection"

    invoke-virtual {p2, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 209
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 211
    nop

    .line 212
    const-string/jumbo v5, "syncaction"

    invoke-virtual {p2, v5}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    .line 211
    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 213
    iget-object v5, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/16 v6, 0xd

    invoke-virtual {v5, v6, v4}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v0

    .line 215
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "insertToImdnNotificationBufferDB: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .end local v4    # "cv":Landroid/content/ContentValues;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 217
    .end local v3    # "i":I
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    .line 218
    return-wide v0

    .line 220
    :cond_2
    return-wide v0
.end method

.method public insertToRCSMessagesBufferDB(Landroid/database/Cursor;Ljava/lang/String;Landroid/content/ContentValues;)J
    .locals 10
    .param p1, "cursor"    # Landroid/database/Cursor;
    .param p2, "line"    # Ljava/lang/String;
    .param p3, "cvFlags"    # Landroid/content/ContentValues;

    .line 154
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertToRCSMessagesBufferDB(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    const-wide/16 v0, 0x0

    .line 156
    .local v0, "row":J
    sget-object v2, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "we do get something from RCS messages: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    nop

    .line 159
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/CursorContentValueTranslator;->convertRCSimfttoCV(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v2

    .line 160
    .local v2, "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    if-nez v2, :cond_0

    .line 161
    const-wide/16 v3, 0x0

    return-wide v3

    .line 163
    :cond_0
    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "insertToRCSMessagesBufferDB size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ge v3, v4, :cond_4

    .line 165
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ContentValues;

    .line 166
    .local v4, "cv":Landroid/content/ContentValues;
    const-string/jumbo v6, "remote_uri"

    invoke-virtual {v4, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 167
    .local v6, "remoteUri":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "["

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "]check this number"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isNeedCheckBlockedNumberBeforeCopyRcsDb()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 169
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    .line 170
    invoke-static {v7, v6}, Landroid/provider/BlockedNumberContract;->isBlocked(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 171
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "The number ["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] has been add to block list. This message should avoid to save to BuffedDB!"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    goto :goto_2

    .line 175
    :cond_1
    nop

    .line 176
    const-string/jumbo v7, "syncdirection"

    invoke-virtual {p3, v7}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    .line 175
    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 177
    nop

    .line 178
    const-string/jumbo v7, "syncaction"

    invoke-virtual {p3, v7}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    .line 177
    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 179
    const-string v7, "linenum"

    invoke-virtual {v4, v7, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v7, v5, v4}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v0

    .line 182
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "insertToRCSMessagesBufferDB: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    const-string v5, "imdn_message_id"

    invoke-virtual {v4, v5}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 184
    .local v5, "imdnid":Ljava/lang/String;
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryImdnUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .local v7, "csimdn":Landroid/database/Cursor;
    const/4 v8, 0x0

    .line 185
    if-eqz v7, :cond_2

    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9

    if-eqz v9, :cond_2

    .line 186
    invoke-virtual {p0, v7, p3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertToImdnNotificationBufferDB(Landroid/database/Cursor;Landroid/content/ContentValues;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 184
    :catchall_0
    move-exception v8

    .end local v0    # "row":J
    .end local v2    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .end local v3    # "i":I
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v5    # "imdnid":Ljava/lang/String;
    .end local v6    # "remoteUri":Ljava/lang/String;
    .end local v7    # "csimdn":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .end local p1    # "cursor":Landroid/database/Cursor;
    .end local p2    # "line":Ljava/lang/String;
    .end local p3    # "cvFlags":Landroid/content/ContentValues;
    :try_start_1
    throw v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 188
    .restart local v0    # "row":J
    .restart local v2    # "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .restart local v3    # "i":I
    .restart local v4    # "cv":Landroid/content/ContentValues;
    .restart local v5    # "imdnid":Ljava/lang/String;
    .restart local v6    # "remoteUri":Ljava/lang/String;
    .restart local v7    # "csimdn":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    .restart local p2    # "line":Ljava/lang/String;
    .restart local p3    # "cvFlags":Landroid/content/ContentValues;
    :catchall_1
    move-exception v9

    invoke-static {v8, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v9

    :cond_2
    :goto_1
    if-eqz v7, :cond_3

    invoke-static {v8, v7}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 164
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v5    # "imdnid":Ljava/lang/String;
    .end local v6    # "remoteUri":Ljava/lang/String;
    .end local v7    # "csimdn":Landroid/database/Cursor;
    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 190
    .end local v3    # "i":I
    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ne v3, v5, :cond_5

    .line 191
    return-wide v0

    .line 193
    :cond_5
    return-wide v0
.end method

.method public insertToRCSParticipantsBufferDB(Landroid/database/Cursor;)V
    .locals 8
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 224
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "we do get something from RCS participants: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 226
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    nop

    .line 228
    invoke-static {p1}, Lcom/sec/internal/ims/cmstore/utils/CursorContentValueTranslator;->convertRCSparticipantstoCV(Landroid/database/Cursor;)Ljava/util/ArrayList;

    move-result-object v0

    .line 229
    .local v0, "cvs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    if-nez v0, :cond_0

    .line 230
    return-void

    .line 232
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertToRCSParticipantsBufferDB size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 234
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ContentValues;

    .line 235
    .local v2, "cv":Landroid/content/ContentValues;
    const/4 v3, 0x2

    invoke-virtual {p0, v3, v2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertDeviceMsgToBuffer(ILandroid/content/ContentValues;)J

    move-result-wide v3

    .line 237
    .local v3, "row":J
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "insertToRCSParticipantsBufferDB: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    .end local v2    # "cv":Landroid/content/ContentValues;
    .end local v3    # "row":J
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 239
    .end local v1    # "i":I
    :cond_1
    return-void
.end method

.method public queryAllSession()Landroid/database/Cursor;
    .locals 2

    .line 242
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryAllSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryAllSession()Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBufferDBSessionUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 1366
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryBufferDBSessionUsingChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1367
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->querySessionByChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBufferDbandUpdateRcsMessageDb(Ljava/lang/String;)I
    .locals 9
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 743
    const-string v0, "delivered_timestamp"

    const-string v1, "disposition_notification_status"

    const-string v2, "notification_status"

    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "queryBufferDbandUpdateRcsMessageDb: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    const/4 v3, 0x0

    .line 745
    .local v3, "csimdn":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 747
    .local v4, "rowId":I
    :try_start_0
    const-string v5, "imdn_message_id=?"

    .line 749
    .local v5, "select":Ljava/lang/String;
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v6, v7

    .line 750
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v8, 0x0

    invoke-virtual {v7, v8, v5, v6, v8}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    move-object v3, v7

    .line 751
    if-eqz v3, :cond_0

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 752
    new-instance v7, Landroid/content/ContentValues;

    invoke-direct {v7}, Landroid/content/ContentValues;-><init>()V

    .line 753
    .local v7, "cv":Landroid/content/ContentValues;
    nop

    .line 754
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 753
    invoke-virtual {v7, v2, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 755
    nop

    .line 756
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 755
    invoke-virtual {v7, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 757
    nop

    .line 758
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 757
    invoke-virtual {v7, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 759
    const-string v0, "_id"

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 760
    .local v0, "_id":I
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, v0, v7}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->updateMessageFromBufferDb(ILandroid/content/ContentValues;)I

    move-result v1

    move v4, v1

    .line 761
    .end local v0    # "_id":I
    .end local v7    # "cv":Landroid/content/ContentValues;
    goto :goto_0

    .line 762
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "can not find message imdnId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 765
    .end local v5    # "select":Ljava/lang/String;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    :goto_0
    if-eqz v3, :cond_1

    .line 766
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 769
    :cond_1
    return v4

    .line 765
    :catchall_0
    move-exception v0

    if-eqz v3, :cond_2

    .line 766
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_2
    throw v0
.end method

.method public queryIMFTUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 311
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryIMFTUsingChatId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryIMFTUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryIMFTUsingRowId(J)Landroid/database/Cursor;
    .locals 3
    .param p1, "_id"    # J

    .line 321
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryIMFTUsingRowId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryIMFTUsingRowId(J)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryImdnBufferDBandUpdateRcsMessageBufferDb(Ljava/lang/String;I)I
    .locals 11
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "notDisplayedCnt"    # I

    .line 651
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryImdnBufferDBandUpdateRcsMessageBufferDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", notDisplayedCnt="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 652
    const/4 v0, 0x0

    .line 653
    .local v0, "rowId":I
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSImdnUseImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 654
    .local v1, "csimdn":Landroid/database/Cursor;
    if-eqz v1, :cond_6

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 655
    const/4 v2, 0x0

    .line 656
    .local v2, "displayedCnt":I
    const/4 v3, 0x0

    .line 658
    .local v3, "deliveredCnt":I
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 660
    .local v4, "cv":Landroid/content/ContentValues;
    :cond_0
    const-string/jumbo v5, "status"

    .line 661
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 660
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 662
    .local v5, "imdnStatus":I
    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v7, "timestamp"

    const-string v8, "disposition_notification_status"

    const-string v9, "notification_status"

    if-ne v5, v6, :cond_1

    .line 663
    add-int/lit8 v2, v2, 0x1

    .line 665
    :try_start_1
    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v9, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 666
    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 667
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 666
    invoke-virtual {v4, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 668
    const-string v6, "displayed_timestamp"

    .line 669
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 668
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v4, v6, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 670
    :cond_1
    sget-object v6, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v6

    if-ne v5, v6, :cond_2

    .line 671
    add-int/lit8 v3, v3, 0x1

    .line 673
    .end local v5    # "imdnStatus":I
    :cond_2
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_0

    .line 674
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "queryImdnBufferDBandUpdateRcsMessageBufferDb: displayedCnt="

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ", deliveredCnt="

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 677
    if-nez v2, :cond_3

    if-lez v3, :cond_3

    .line 678
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 679
    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v9, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 680
    sget-object v5, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 681
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 680
    invoke-virtual {v4, v8, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 682
    const-string v5, "delivered_timestamp"

    .line 683
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 682
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 686
    :cond_3
    const/4 v5, 0x0

    if-lez v2, :cond_5

    .line 687
    sub-int v6, p2, v2

    .line 688
    .local v6, "newNotDisplayedCnt":I
    const-string v7, "not_displayed_counter"

    if-ltz v6, :cond_4

    move v8, v6

    goto :goto_1

    :cond_4
    move v8, v5

    :goto_1
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 691
    .end local v6    # "newNotDisplayedCnt":I
    :cond_5
    invoke-virtual {v4}, Landroid/content/ContentValues;->size()I

    move-result v6

    if-lez v6, :cond_6

    .line 692
    const-string v6, "imdn_message_id=?"

    .line 693
    .local v6, "selection":Ljava/lang/String;
    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    aput-object p1, v7, v5

    move-object v5, v7

    .line 694
    .local v5, "selectionArgs":[Ljava/lang/String;
    iget-object v7, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v7, v4, v6, v5}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v7

    goto :goto_2

    .line 653
    .end local v2    # "displayedCnt":I
    .end local v3    # "deliveredCnt":I
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    :catchall_0
    move-exception v2

    .end local v0    # "rowId":I
    .end local v1    # "csimdn":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .end local p1    # "imdnId":Ljava/lang/String;
    .end local p2    # "notDisplayedCnt":I
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 697
    .restart local v0    # "rowId":I
    .restart local v1    # "csimdn":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;
    .restart local p1    # "imdnId":Ljava/lang/String;
    .restart local p2    # "notDisplayedCnt":I
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_6
    :goto_2
    if-eqz v1, :cond_7

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 698
    .end local v1    # "csimdn":Landroid/database/Cursor;
    :cond_7
    return v0
.end method

.method public queryImdnMessagesToUpload()Landroid/database/Cursor;
    .locals 7

    .line 140
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryImdnMessagesToUpload()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    const-string/jumbo v0, "syncdirection=? AND (res_url IS NULL OR res_url = \'\') AND timestamp > ?"

    .line 145
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 146
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 147
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    .line 148
    const-wide/16 v5, 0x888

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 147
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 149
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSImdnMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryImdnUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 316
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryImdnUsingImdnId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryNotificationUsingImdn(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 247
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryParticipantsUsingChatId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryRCSBufferDBwithResUrl(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "url"    # Ljava/lang/String;

    .line 1320
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSBufferDBwithResUrl: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryTablewithResUrl(ILjava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryRCSMessagesByChatId(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "_id"    # Ljava/lang/String;
    .param p2, "orderBy"    # Ljava/lang/String;

    .line 132
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSMessagesByChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    const-string v0, "chat_id=?"

    .line 134
    .local v0, "selectionSession":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 135
    .local v1, "selectionArgssession":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, p2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryRCSMessagesToUpload()Landroid/database/Cursor;
    .locals 7

    .line 118
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryRCSMessagesToUpload()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    const-string/jumbo v0, "syncdirection=? AND (res_url IS NULL OR res_url = \'\') AND inserted_timestamp > ?"

    .line 123
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->ToSendCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 124
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 125
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    .line 126
    const-wide/16 v5, 0x888

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 125
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 127
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryRcsDBMessageUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 326
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRcsDBMessageUsingImdnId(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->queryRcsDBMessageUsingImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public querySessionUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 1361
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySessionUsingChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1362
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->querySessionUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryToCloudUnsyncedRcs()Landroid/database/Cursor;
    .locals 7

    .line 1340
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryToCloudUnsyncedRcs: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1341
    const-string/jumbo v0, "syncdirection=? AND res_url IS NOT NULL AND inserted_timestamp > ?"

    .line 1344
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingCloud:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    .line 1345
    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 1346
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-object v4, Ljava/util/concurrent/TimeUnit;->HOURS:Ljava/util/concurrent/TimeUnit;

    .line 1347
    const-wide/16 v5, 0xa

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 1346
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 1348
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryToDeviceUnDownloadedRcs(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "linenum"    # Ljava/lang/String;

    .line 1330
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryToDeviceUnDownloadedRcs: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1331
    const-string/jumbo v0, "syncaction=? AND linenum=?"

    .line 1333
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->DownLoad:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    .line 1335
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryToDeviceUnsyncedRcs()Landroid/database/Cursor;
    .locals 4

    .line 1353
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryToDeviceUnsyncedRcs: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    const-string/jumbo v0, "syncdirection=?"

    .line 1355
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->UpdatingDevice:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$DirectionFlag;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 1356
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public searchBufferNotificationUsingImdn(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 88
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "searchBufferNotificationUsingImdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSImdnUseImdnId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public searchBufferNotificationUsingImdnAndTelUri(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "telUri"    # Ljava/lang/String;

    .line 93
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "searchBufferNotificationUsingImdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", telUri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSImdnUseImdnIdAndTelUri(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public searchIMFTBufferUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;

    .line 108
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "searchIMFTBufferUsingChatId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    const-string v0, "chat_id=?"

    .line 110
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 113
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public searchIMFTBufferUsingImdn(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "line"    # Ljava/lang/String;

    .line 65
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "searchIMFTBufferUsingImdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " line:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-static {p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 65
    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v0

    invoke-interface {v0}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isMultiLineSupported()Z

    move-result v0

    .line 68
    .local v0, "isMultiLine":Z
    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 69
    const-string v4, "imdn_message_id=? AND linenum=?"

    .line 71
    .local v4, "select":Ljava/lang/String;
    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    aput-object p1, v5, v1

    aput-object p2, v5, v2

    move-object v1, v5

    .line 74
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v2, v3, v4, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2

    .line 77
    .end local v1    # "selectionArgs":[Ljava/lang/String;
    .end local v4    # "select":Ljava/lang/String;
    :cond_0
    const-string v4, "imdn_message_id=?"

    .line 79
    .restart local v4    # "select":Ljava/lang/String;
    new-array v2, v2, [Ljava/lang/String;

    aput-object p1, v2, v1

    move-object v1, v2

    .line 82
    .restart local v1    # "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v2, v3, v4, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public searchIMFTBufferUsingRowId(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "rowId"    # Ljava/lang/String;

    .line 98
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "searchIMFTBufferUsingRowId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    const-string v0, "_id=?"

    .line 100
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 103
    .local v1, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v0, v1, v3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->queryRCSMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public searchOrCreateSession(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Ljava/lang/String;
    .locals 24
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 392
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "searchOrCreateSession: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    const/4 v3, 0x0

    .line 394
    .local v3, "chatId":Ljava/lang/String;
    iget-object v4, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    if-eqz v4, :cond_1f

    iget-object v4, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1f

    iget-object v4, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    .line 395
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_d

    .line 399
    :cond_0
    const/4 v4, 0x0

    .line 400
    .local v4, "cursorSession":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 401
    .local v5, "cursorMessage":Landroid/database/Cursor;
    const/4 v6, 0x0

    .line 402
    .local v6, "cursorParticipants":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 403
    .local v7, "preferedline":Lcom/sec/ims/util/ImsUri;
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isMultiLineSupported()Z

    move-result v8

    if-eqz v8, :cond_1

    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    if-eqz v8, :cond_1

    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    .line 406
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v9

    .line 405
    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 407
    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    invoke-static {v8}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    .line 410
    :cond_1
    :try_start_0
    iget-object v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_2

    .line 411
    :try_start_1
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-virtual {v8, v10, v7}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->querySessionByParticipants(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v8

    goto :goto_0

    .line 566
    :catchall_0
    move-exception v0

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    goto/16 :goto_c

    .line 563
    :catch_0
    move-exception v0

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    goto/16 :goto_a

    .line 414
    :cond_2
    :try_start_2
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v8

    invoke-interface {v8}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->querySessionByConversation()Z

    move-result v8
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_8
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    if-eqz v8, :cond_3

    .line 416
    :try_start_3
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->querySessionByConversationId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v4, v8

    goto :goto_0

    .line 417
    :cond_3
    :try_start_4
    iget-boolean v8, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->IS_OPEN_GROUP:Z
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_8
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    if-eqz v8, :cond_4

    .line 418
    :try_start_5
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    invoke-virtual {v8, v10}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->querySessionByConversationId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_5
    .catch Ljava/lang/NullPointerException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v4, v8

    goto :goto_0

    .line 420
    :cond_4
    :try_start_6
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-virtual {v8, v10, v7}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->querySessionByParticipants(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_6
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_6} :catch_8
    .catchall {:try_start_6 .. :try_end_6} :catchall_8

    move-object v4, v8

    .line 425
    :goto_0
    const-string/jumbo v8, "phone"

    const-string v10, "chat_id"

    const-string/jumbo v11, "sim_imsi"

    const-string/jumbo v12, "subject"

    if-eqz v4, :cond_e

    :try_start_7
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v13

    if-eqz v13, :cond_e

    .line 426
    nop

    .line 427
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 426
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v3, v9

    .line 428
    sget-object v9, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "searchOrCreateSession, chatId found = "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    const-string v9, "inserted_timestamp DESC"

    .line 431
    .local v9, "orderBy":Ljava/lang/String;
    invoke-virtual {v1, v3, v9}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryRCSMessagesByChatId(Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10
    :try_end_7
    .catch Ljava/lang/NullPointerException; {:try_start_7 .. :try_end_7} :catch_8
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    move-object v5, v10

    .line 432
    const-wide/16 v13, 0x0

    .line 433
    .local v13, "timeStamp":J
    if-eqz v5, :cond_5

    :try_start_8
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10

    if-eqz v10, :cond_5

    .line 434
    const-string v10, "inserted_timestamp"

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v15
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    move-wide v13, v15

    .line 436
    :cond_5
    :try_start_9
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_9
    .catch Ljava/lang/NullPointerException; {:try_start_9 .. :try_end_9} :catch_6
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    move-object/from16 v16, v5

    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .local v16, "cursorMessage":Landroid/database/Cursor;
    :try_start_a
    const-string v5, "getDateFromDateString(objt.DATE)="

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;
    :try_end_a
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    move-object/from16 v17, v6

    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .local v17, "cursorParticipants":Landroid/database/Cursor;
    :try_start_b
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getDateFromDateString(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v15, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ", timeStamp="

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    sget-object v5, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "objt.IS_CPM_GROUP = "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->IS_CPM_GROUP:Z

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 441
    .local v5, "mImsi":Ljava/lang/String;
    iget-object v6, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 442
    .local v6, "telephony":Landroid/telephony/TelephonyManager;
    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v8

    .line 443
    .local v8, "simImsi":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v6

    .end local v6    # "telephony":Landroid/telephony/TelephonyManager;
    .local v18, "telephony":Landroid/telephony/TelephonyManager;
    const-string v6, " | update session sim imsi : "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_b .. :try_end_b} :catch_4
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    if-eqz v6, :cond_6

    :try_start_c
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6

    .line 445
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 446
    .local v6, "contentValues":Landroid/content/ContentValues;
    invoke-virtual {v6, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    invoke-virtual {v1, v3, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateSessionBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I

    .line 448
    invoke-virtual {v1, v3, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSSessionDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    :try_end_c
    .catch Ljava/lang/NullPointerException; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    goto :goto_1

    .line 566
    .end local v5    # "mImsi":Ljava/lang/String;
    .end local v6    # "contentValues":Landroid/content/ContentValues;
    .end local v8    # "simImsi":Ljava/lang/String;
    .end local v9    # "orderBy":Ljava/lang/String;
    .end local v13    # "timeStamp":J
    .end local v18    # "telephony":Landroid/telephony/TelephonyManager;
    :catchall_1
    move-exception v0

    move-object/from16 v19, v7

    move-object/from16 v5, v16

    move-object v7, v3

    move-object v3, v0

    goto/16 :goto_c

    .line 563
    :catch_1
    move-exception v0

    move-object/from16 v19, v7

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object v7, v3

    move-object v3, v0

    goto/16 :goto_a

    .line 451
    .restart local v5    # "mImsi":Ljava/lang/String;
    .restart local v8    # "simImsi":Ljava/lang/String;
    .restart local v9    # "orderBy":Ljava/lang/String;
    .restart local v13    # "timeStamp":J
    .restart local v18    # "telephony":Landroid/telephony/TelephonyManager;
    :cond_6
    :goto_1
    :try_start_d
    iget-boolean v6, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->IS_CPM_GROUP:Z

    if-eqz v6, :cond_d

    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v6

    invoke-interface {v6}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->shouldCareGroupChatAttribute()Z

    move-result v6

    if-eqz v6, :cond_d

    iget-object v6, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DATE:Ljava/lang/String;

    invoke-virtual {v1, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getDateFromDateString(Ljava/lang/String;)J

    move-result-wide v10

    cmp-long v6, v10, v13

    if-lez v6, :cond_d

    .line 452
    sget-object v6, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v10, "current message is newer than those in DB, so consider updating group attributes."

    invoke-static {v6, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    nop

    .line 454
    invoke-interface {v4, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 453
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 456
    .local v6, "originalSubject":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v15, "originalSubject: "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ", subjectInObject: "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->SUBJECT:Ljava/lang/String;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    new-instance v10, Landroid/content/ContentValues;

    invoke-direct {v10}, Landroid/content/ContentValues;-><init>()V
    :try_end_d
    .catch Ljava/lang/NullPointerException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 459
    .local v10, "cv":Landroid/content/ContentValues;
    if-eqz v6, :cond_7

    :try_start_e
    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->SUBJECT:Ljava/lang/String;

    if-eqz v11, :cond_7

    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->SUBJECT:Ljava/lang/String;

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_7

    .line 460
    sget-object v11, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v15, "subject has been changed, update it"

    invoke-static {v11, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iget-object v11, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->SUBJECT:Ljava/lang/String;

    invoke-virtual {v10, v12, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 464
    :cond_7
    :try_start_f
    invoke-virtual {v10}, Landroid/content/ContentValues;->size()I

    move-result v11
    :try_end_f
    .catch Ljava/lang/NullPointerException; {:try_start_f .. :try_end_f} :catch_4
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    if-lez v11, :cond_8

    .line 465
    :try_start_10
    invoke-virtual {v1, v3, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateSessionBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I

    .line 466
    invoke-virtual {v1, v3, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateRCSSessionDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    :try_end_10
    .catch Ljava/lang/NullPointerException; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 470
    :cond_8
    :try_start_11
    new-instance v11, Ljava/util/HashSet;

    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-direct {v11, v12}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 471
    .local v11, "participantsInObject":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-virtual {v1, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->queryParticipantsUsingChatId(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v12
    :try_end_11
    .catch Ljava/lang/NullPointerException; {:try_start_11 .. :try_end_11} :catch_4
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 472
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .local v12, "cursorParticipants":Landroid/database/Cursor;
    :goto_2
    :try_start_12
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_b

    .line 473
    const-string/jumbo v15, "uri"

    .line 474
    invoke-interface {v12, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    .line 473
    invoke-interface {v12, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 475
    .local v15, "participant":Ljava/lang/String;
    invoke-static {v15}, Lcom/sec/internal/ims/cmstore/utils/Util;->getNormalizedTelUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v17
    :try_end_12
    .catch Ljava/lang/NullPointerException; {:try_start_12 .. :try_end_12} :catch_3
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    move-object/from16 v19, v17

    .line 476
    .local v19, "telUri":Lcom/sec/ims/util/ImsUri;
    move-object/from16 v20, v5

    .end local v5    # "mImsi":Ljava/lang/String;
    .local v20, "mImsi":Ljava/lang/String;
    const-string/jumbo v5, "participant = "

    move-object/from16 v21, v6

    move-object/from16 v6, v19

    .end local v19    # "telUri":Lcom/sec/ims/util/ImsUri;
    .local v6, "telUri":Lcom/sec/ims/util/ImsUri;
    .local v21, "originalSubject":Ljava/lang/String;
    if-nez v6, :cond_9

    .line 477
    move-object/from16 v19, v7

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .local v19, "preferedline":Lcom/sec/ims/util/ImsUri;
    :try_start_13
    sget-object v7, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    move-object/from16 v22, v8

    .end local v8    # "simImsi":Ljava/lang/String;
    .local v22, "simImsi":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", telUri == null"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    move-object/from16 v7, v19

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v8, v22

    goto :goto_2

    .line 480
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .end local v22    # "simImsi":Ljava/lang/String;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v8    # "simImsi":Ljava/lang/String;
    :cond_9
    move-object/from16 v19, v7

    move-object/from16 v22, v8

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "simImsi":Ljava/lang/String;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v22    # "simImsi":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v23, v9

    .end local v9    # "orderBy":Ljava/lang/String;
    .local v23, "orderBy":Ljava/lang/String;
    const-string v9, ", telUri = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 482
    invoke-interface {v11, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 485
    invoke-interface {v11, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 486
    sget-object v7, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " contains."

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 490
    :cond_a
    const-string v7, "_id"

    .line 491
    invoke-interface {v12, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 490
    invoke-interface {v12, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 492
    .local v7, "_id":J
    invoke-virtual {v1, v15, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteParticipantsFromBufferDb(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    invoke-virtual {v1, v7, v8}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->deleteParticipantsUsingRowId(J)I

    .line 494
    sget-object v9, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    move-object/from16 v17, v6

    .end local v6    # "telUri":Lcom/sec/ims/util/ImsUri;
    .local v17, "telUri":Lcom/sec/ims/util/ImsUri;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " is deleted from DB"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    .end local v7    # "_id":J
    .end local v15    # "participant":Ljava/lang/String;
    .end local v17    # "telUri":Lcom/sec/ims/util/ImsUri;
    :goto_3
    move-object/from16 v7, v19

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v8, v22

    move-object/from16 v9, v23

    goto/16 :goto_2

    .line 498
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .end local v20    # "mImsi":Ljava/lang/String;
    .end local v21    # "originalSubject":Ljava/lang/String;
    .end local v22    # "simImsi":Ljava/lang/String;
    .end local v23    # "orderBy":Ljava/lang/String;
    .restart local v5    # "mImsi":Ljava/lang/String;
    .local v6, "originalSubject":Ljava/lang/String;
    .local v7, "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v8    # "simImsi":Ljava/lang/String;
    .restart local v9    # "orderBy":Ljava/lang/String;
    :cond_b
    move-object/from16 v20, v5

    move-object/from16 v21, v6

    move-object/from16 v19, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    .end local v5    # "mImsi":Ljava/lang/String;
    .end local v6    # "originalSubject":Ljava/lang/String;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "simImsi":Ljava/lang/String;
    .end local v9    # "orderBy":Ljava/lang/String;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v20    # "mImsi":Ljava/lang/String;
    .restart local v21    # "originalSubject":Ljava/lang/String;
    .restart local v22    # "simImsi":Ljava/lang/String;
    .restart local v23    # "orderBy":Ljava/lang/String;
    invoke-interface {v11}, Ljava/util/Set;->size()I

    move-result v5

    if-lez v5, :cond_c

    .line 500
    invoke-virtual {v1, v11, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertNewParticipantToBufferDB(Ljava/util/Set;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    .line 502
    .local v5, "contentValuesList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSParticipantsDb(Ljava/util/ArrayList;)V

    .line 503
    sget-object v6, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "participants = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " are added into DB"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13
    .catch Ljava/lang/NullPointerException; {:try_start_13 .. :try_end_13} :catch_2
    .catchall {:try_start_13 .. :try_end_13} :catchall_2

    .line 506
    .end local v5    # "contentValuesList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .end local v10    # "cv":Landroid/content/ContentValues;
    .end local v11    # "participantsInObject":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v13    # "timeStamp":J
    .end local v18    # "telephony":Landroid/telephony/TelephonyManager;
    .end local v20    # "mImsi":Ljava/lang/String;
    .end local v21    # "originalSubject":Ljava/lang/String;
    .end local v22    # "simImsi":Ljava/lang/String;
    .end local v23    # "orderBy":Ljava/lang/String;
    :cond_c
    move-object v6, v12

    goto :goto_4

    .line 566
    :catchall_2
    move-exception v0

    move-object v7, v3

    move-object/from16 v17, v12

    move-object/from16 v5, v16

    move-object v3, v0

    goto/16 :goto_c

    .line 563
    :catch_2
    move-exception v0

    move-object v7, v3

    move-object v6, v12

    move-object/from16 v5, v16

    move-object v3, v0

    goto/16 :goto_a

    .line 566
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catchall_3
    move-exception v0

    move-object/from16 v19, v7

    move-object v7, v3

    move-object/from16 v17, v12

    move-object/from16 v5, v16

    move-object v3, v0

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_c

    .line 563
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catch_3
    move-exception v0

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v6, v12

    move-object/from16 v5, v16

    move-object v3, v0

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_a

    .line 451
    .end local v12    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .local v5, "mImsi":Ljava/lang/String;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v8    # "simImsi":Ljava/lang/String;
    .restart local v9    # "orderBy":Ljava/lang/String;
    .restart local v13    # "timeStamp":J
    .local v17, "cursorParticipants":Landroid/database/Cursor;
    .restart local v18    # "telephony":Landroid/telephony/TelephonyManager;
    :cond_d
    move-object/from16 v20, v5

    move-object/from16 v19, v7

    move-object/from16 v22, v8

    move-object/from16 v23, v9

    .line 506
    .end local v5    # "mImsi":Ljava/lang/String;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "simImsi":Ljava/lang/String;
    .end local v9    # "orderBy":Ljava/lang/String;
    .end local v13    # "timeStamp":J
    .end local v18    # "telephony":Landroid/telephony/TelephonyManager;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    move-object/from16 v6, v17

    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .local v6, "cursorParticipants":Landroid/database/Cursor;
    :goto_4
    move-object/from16 v17, v6

    goto/16 :goto_9

    .line 566
    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    :catchall_4
    move-exception v0

    move-object/from16 v19, v7

    move-object v7, v3

    move-object/from16 v5, v16

    move-object v3, v0

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_c

    .line 563
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catch_4
    move-exception v0

    move-object/from16 v19, v7

    move-object v7, v3

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move-object v3, v0

    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_a

    .line 566
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catchall_5
    move-exception v0

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object/from16 v5, v16

    move-object v3, v0

    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_c

    .line 563
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catch_5
    move-exception v0

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object/from16 v5, v16

    move-object v3, v0

    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_a

    .line 566
    .end local v16    # "cursorMessage":Landroid/database/Cursor;
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .local v5, "cursorMessage":Landroid/database/Cursor;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catchall_6
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v16    # "cursorMessage":Landroid/database/Cursor;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_c

    .line 563
    .end local v16    # "cursorMessage":Landroid/database/Cursor;
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v5    # "cursorMessage":Landroid/database/Cursor;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catch_6
    move-exception v0

    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v16    # "cursorMessage":Landroid/database/Cursor;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto/16 :goto_a

    .line 425
    .end local v16    # "cursorMessage":Landroid/database/Cursor;
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v5    # "cursorMessage":Landroid/database/Cursor;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :cond_e
    move-object/from16 v17, v6

    move-object/from16 v19, v7

    .line 507
    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :try_start_14
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 509
    .local v6, "cv":Landroid/content/ContentValues;
    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    iget-object v13, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    .line 510
    invoke-static {v13}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    .line 509
    invoke-static {v7, v13, v9}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Z)Ljava/lang/String;

    move-result-object v7

    move-object v3, v7

    .line 511
    invoke-virtual {v6, v10, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    const-string/jumbo v7, "own_sim_imsi"

    .line 513
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v10

    .line 512
    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    const-string v7, "is_group_chat"

    .line 515
    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v10}, Ljava/util/Set;->size()I

    move-result v10

    const/4 v13, 0x0

    if-le v10, v9, :cond_f

    move v10, v9

    goto :goto_5

    :cond_f
    move v10, v13

    :goto_5
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 514
    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 516
    const-string v7, "is_ft_group_chat"

    .line 517
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 516
    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 518
    const-string/jumbo v7, "status"

    sget-object v10, Lcom/sec/internal/ims/im/ChatData$State;->INACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 519
    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->SUBJECT:Ljava/lang/String;

    invoke-virtual {v6, v12, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mNomalizedOtherParticipants:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v7
    :try_end_14
    .catch Ljava/lang/NullPointerException; {:try_start_14 .. :try_end_14} :catch_7
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    const-string v10, "chat_type"

    if-le v7, v9, :cond_13

    .line 521
    :try_start_15
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->shouldCareGroupChatAttribute()Z

    move-result v7

    if-eqz v7, :cond_11

    .line 522
    iget-boolean v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->IS_OPEN_GROUP:Z

    if-eqz v7, :cond_10

    sget-object v7, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    goto :goto_6

    .line 523
    :cond_10
    sget-object v7, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    :goto_6
    nop

    .line 524
    .local v7, "chatTypeInObject":Lcom/sec/internal/ims/im/ChatData$ChatType;
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v10, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 525
    .end local v7    # "chatTypeInObject":Lcom/sec/internal/ims/im/ChatData$ChatType;
    goto :goto_7

    .line 527
    :cond_11
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v7

    invoke-interface {v7}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->querySessionByConversation()Z

    move-result v7

    if-eqz v7, :cond_12

    .line 528
    sget-object v7, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_7

    .line 530
    :cond_12
    sget-object v7, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_7

    .line 534
    :cond_13
    sget-object v7, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v10, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 536
    :goto_7
    const-string v7, "is_muted"

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 537
    const-string v7, "max_participants_count"

    const/16 v10, 0x64

    .line 538
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 537
    invoke-virtual {v6, v7, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 539
    const-string v7, "imdn_notifications_availability"

    .line 540
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 539
    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 541
    const-string v7, "direction"

    .line 542
    const-string v9, "IN"

    iget-object v10, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DIRECTION:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_14

    sget-object v9, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v9

    goto :goto_8

    .line 543
    :cond_14
    sget-object v9, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v9

    .line 542
    :goto_8
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 541
    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 544
    const-string v7, "conversation_id"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONVERSATION_ID:Ljava/lang/String;

    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    const-string v7, "contribution_id"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->CONTRIBUTION_ID:Ljava/lang/String;

    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    if-eqz v7, :cond_15

    iget-object v7, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    .line 547
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserTelCtn()Ljava/lang/String;

    move-result-object v9

    .line 546
    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_15

    .line 548
    const-string/jumbo v7, "preferred_uri"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    :cond_15
    const-string v7, "linenum"

    iget-object v9, v2, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->mLine:Ljava/lang/String;

    invoke-virtual {v6, v7, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    iget-object v7, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mContext:Landroid/content/Context;

    invoke-virtual {v7, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/telephony/TelephonyManager;

    .line 554
    .local v7, "telephony":Landroid/telephony/TelephonyManager;
    invoke-virtual {v7}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v8

    .line 555
    .restart local v8    # "simImsi":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "session sim imsi : "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    invoke-virtual {v6, v11, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    const/16 v9, 0xa

    invoke-virtual {v1, v9, v6}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertTable(ILandroid/content/ContentValues;)J

    .line 558
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->insertRCSParticipantToBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    .line 560
    .local v9, "listPart":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    iget-object v10, v1, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v10, v6, v9}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->insertSessionFromBufferDbToRCSDb(Landroid/content/ContentValues;Ljava/util/ArrayList;)I

    move-result v10

    .line 561
    .local v10, "sessionId":I
    invoke-direct {v1, v3, v10}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateBufferDbChatIdFromRcsDb(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11
    :try_end_15
    .catch Ljava/lang/NullPointerException; {:try_start_15 .. :try_end_15} :catch_7
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    move-object v3, v11

    move-object/from16 v16, v5

    .line 566
    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .end local v6    # "cv":Landroid/content/ContentValues;
    .end local v7    # "telephony":Landroid/telephony/TelephonyManager;
    .end local v8    # "simImsi":Ljava/lang/String;
    .end local v9    # "listPart":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/ContentValues;>;"
    .end local v10    # "sessionId":I
    .restart local v16    # "cursorMessage":Landroid/database/Cursor;
    :goto_9
    if-eqz v4, :cond_16

    .line 567
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 569
    :cond_16
    if-eqz v16, :cond_17

    .line 570
    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 572
    :cond_17
    if-eqz v17, :cond_1b

    .line 573
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V

    goto :goto_b

    .line 566
    .end local v16    # "cursorMessage":Landroid/database/Cursor;
    .restart local v5    # "cursorMessage":Landroid/database/Cursor;
    :catchall_7
    move-exception v0

    move-object v7, v3

    move-object v3, v0

    goto :goto_c

    .line 563
    :catch_7
    move-exception v0

    move-object v7, v3

    move-object/from16 v6, v17

    move-object v3, v0

    goto :goto_a

    .line 566
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .local v6, "cursorParticipants":Landroid/database/Cursor;
    .local v7, "preferedline":Lcom/sec/ims/util/ImsUri;
    :catchall_8
    move-exception v0

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    goto :goto_c

    .line 563
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :catch_8
    move-exception v0

    move-object/from16 v17, v6

    move-object/from16 v19, v7

    move-object v7, v3

    move-object v3, v0

    .line 564
    .local v3, "e0":Ljava/lang/NullPointerException;
    .local v7, "chatId":Ljava/lang/String;
    .restart local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    :goto_a
    :try_start_16
    sget-object v8, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "nullpointer exception: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    .line 566
    nop

    .end local v3    # "e0":Ljava/lang/NullPointerException;
    if-eqz v4, :cond_18

    .line 567
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 569
    :cond_18
    if-eqz v5, :cond_19

    .line 570
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 572
    :cond_19
    if-eqz v6, :cond_1a

    .line 573
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 576
    :cond_1a
    move-object/from16 v16, v5

    move-object/from16 v17, v6

    move-object v3, v7

    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .end local v7    # "chatId":Ljava/lang/String;
    .local v3, "chatId":Ljava/lang/String;
    .restart local v16    # "cursorMessage":Landroid/database/Cursor;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    :cond_1b
    :goto_b
    return-object v3

    .line 566
    .end local v3    # "chatId":Ljava/lang/String;
    .end local v16    # "cursorMessage":Landroid/database/Cursor;
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v5    # "cursorMessage":Landroid/database/Cursor;
    .restart local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v7    # "chatId":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v3, v0

    move-object/from16 v17, v6

    .end local v6    # "cursorParticipants":Landroid/database/Cursor;
    .restart local v17    # "cursorParticipants":Landroid/database/Cursor;
    :goto_c
    if-eqz v4, :cond_1c

    .line 567
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    .line 569
    :cond_1c
    if-eqz v5, :cond_1d

    .line 570
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 572
    :cond_1d
    if-eqz v17, :cond_1e

    .line 573
    invoke-interface/range {v17 .. v17}, Landroid/database/Cursor;->close()V

    :cond_1e
    throw v3

    .line 396
    .end local v4    # "cursorSession":Landroid/database/Cursor;
    .end local v5    # "cursorMessage":Landroid/database/Cursor;
    .end local v7    # "chatId":Ljava/lang/String;
    .end local v17    # "cursorParticipants":Landroid/database/Cursor;
    .end local v19    # "preferedline":Lcom/sec/ims/util/ImsUri;
    .restart local v3    # "chatId":Ljava/lang/String;
    :cond_1f
    :goto_d
    sget-object v4, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string/jumbo v5, "searchOrCreateSession, invalid OMA param issue"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    return-object v3
.end method

.method public updateParticipantsBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 4
    .param p1, "uri"    # Ljava/lang/String;
    .param p2, "cvupdate"    # Landroid/content/ContentValues;

    .line 274
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateParticipantsBufferDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    const-string/jumbo v0, "uri=?"

    .line 276
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 278
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/content/ContentValues;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 279
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v2, p2, v0, v1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSParticipantsTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    return v2

    .line 281
    :cond_0
    return v2
.end method

.method public updateRCSMessageDb(ILandroid/content/ContentValues;)I
    .locals 3
    .param p1, "_id"    # I
    .param p2, "cvupdate"    # Landroid/content/ContentValues;

    .line 1266
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRCSMessageDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1269
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 1270
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->updateMessageFromBufferDb(ILandroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 1272
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public updateRCSMessageInBufferDBUsingObject(Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 5
    .param p1, "objt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;
    .param p2, "cv"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 1054
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRCSMessageInBufferDBUsingObject: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1055
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1056
    .local v0, "cvPayload":Landroid/content/ContentValues;
    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-object v1, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v1, v1

    if-lez v1, :cond_2

    .line 1057
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1058
    .local v1, "validPayload":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    array-length v3, v3

    if-le v3, v2, :cond_0

    .line 1059
    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    const-string v4, "APPLICATION/VND.GSMA.BOTSUGGESTION.V1.0+JSON"

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->getValidPayload([Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 1061
    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_1

    .line 1062
    sget-object v3, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    const-string v4, "no visible payload!"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1063
    iget-object v3, p1, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->payloadPart:[Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1065
    :cond_1
    invoke-virtual {p0, v1, p1}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->handlePayloadWithThumbnail(Ljava/util/ArrayList;Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1068
    .end local v1    # "validPayload":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/omanetapi/nms/data/PayloadPartInfo;>;"
    :cond_2
    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->putAll(Landroid/content/ContentValues;)V

    .line 1069
    invoke-virtual {p0, v2, p2, p3, p4}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    return v1
.end method

.method public updateRCSNotificationUsingImsdId(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "cvupdate"    # Landroid/content/ContentValues;

    .line 813
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRCSNotificationUsingImsdId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 816
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 817
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->updateRCSNotificationUsingImsdId(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 819
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public updateRCSParticipantsDb(JLandroid/content/ContentValues;)I
    .locals 3
    .param p1, "_id"    # J
    .param p3, "cvupdate"    # Landroid/content/ContentValues;

    .line 264
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRCSMessageDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    invoke-virtual {p3}, Landroid/content/ContentValues;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 267
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->updateParticipantsFromBufferDbToRCSDb(JLandroid/content/ContentValues;)I

    move-result v0

    return v0

    .line 269
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public updateRCSSessionDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 3
    .param p1, "_id"    # Ljava/lang/String;
    .param p2, "cvupdate"    # Landroid/content/ContentValues;

    .line 1296
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRCSSessionDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1297
    invoke-direct {p0, p2}, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->removeExtensionColumns(Landroid/content/ContentValues;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1299
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/content/ContentValues;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 1300
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mRCSStorage:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;

    invoke-virtual {v1, p1, v0}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageRCSStorageAdapter;->updateSessionFromBufferDbToRCSDb(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v1

    return v1

    .line 1302
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method public updateRcsMessageBufferDbIfNewIMDNReceived(Ljava/lang/String;IILcom/sec/internal/ims/cmstore/params/ParamOMAObject;)I
    .locals 8
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "notDisplayedCnt"    # I
    .param p3, "rcsMsgDisplayStatus"    # I
    .param p4, "imdnObjt"    # Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;

    .line 702
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateRcsMessageBufferDbIfNewIMDNReceived: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", notDisplayedCnt = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", msgStatus="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 704
    const/4 v0, 0x0

    .line 705
    .local v0, "rowId":I
    move v1, p2

    .line 708
    .local v1, "newNotDisplayedCnt":I
    iget-object v2, p4, Lcom/sec/internal/ims/cmstore/params/ParamOMAObject;->DISPOSITION_STATUS:Ljava/lang/String;

    const-string v3, "displayed"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 709
    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v2

    .local v2, "newIMDNStatus":I
    goto :goto_0

    .line 711
    .end local v2    # "newIMDNStatus":I
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v2

    .line 714
    .restart local v2    # "newIMDNStatus":I
    :goto_0
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 715
    .local v3, "cv":Landroid/content/ContentValues;
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    const/4 v5, 0x0

    const-string v6, "disposition_notification_status"

    const-string v7, "notification_status"

    if-ne v2, v4, :cond_4

    .line 716
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    if-eq p3, v4, :cond_1

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 717
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    if-ne p3, v4, :cond_2

    .line 718
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v7, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 719
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 720
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 719
    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 723
    :cond_2
    add-int/lit8 v1, v1, -0x1

    .line 724
    if-ltz v1, :cond_3

    move v4, v1

    goto :goto_1

    :cond_3
    move v4, v5

    :goto_1
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v6, "not_displayed_counter"

    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_2

    .line 725
    :cond_4
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    if-ne v2, v4, :cond_5

    .line 726
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    if-ne p3, v4, :cond_5

    .line 727
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v7, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 728
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 729
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 728
    invoke-virtual {v3, v6, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 733
    :cond_5
    :goto_2
    invoke-virtual {v3}, Landroid/content/ContentValues;->size()I

    move-result v4

    if-lez v4, :cond_6

    .line 734
    const-string v4, "imdn_message_id=?"

    .line 735
    .local v4, "selection":Ljava/lang/String;
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    aput-object p1, v6, v5

    move-object v5, v6

    .line 736
    .local v5, "selectionArgs":[Ljava/lang/String;
    iget-object v6, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v6, v3, v4, v5}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 739
    .end local v4    # "selection":Ljava/lang/String;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    :cond_6
    return v0
.end method

.method public updateSessionBufferDb(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 4
    .param p1, "_id"    # Ljava/lang/String;
    .param p2, "cvupdate"    # Landroid/content/ContentValues;

    .line 1307
    sget-object v0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateSessionBufferDb: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1309
    const-string v0, "chat_id=?"

    .line 1310
    .local v0, "selectionSession":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1312
    .local v1, "selectionArgssession":[Ljava/lang/String;
    invoke-virtual {p2}, Landroid/content/ContentValues;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 1313
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/querybuilders/RcsQueryBuilder;->mBufferDB:Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;

    invoke-virtual {v2, p2, v0, v1}, Lcom/sec/internal/ims/cmstore/adapters/CloudMessageBufferDBPersister;->updateRCSSessionTable(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    return v2

    .line 1315
    :cond_0
    return v2
.end method
