.class public Lcom/sec/internal/tapi/service/provider/FtProvider;
.super Landroid/content/ContentProvider;
.source "FtProvider.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final RCSAPI:I = 0x1

.field private static final RCSAPI_ID:I = 0x2

.field private static final sUriMatcher:Landroid/content/UriMatcher;


# instance fields
.field private mCache:Lcom/sec/internal/ims/im/ImCache;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 38
    const-class v0, Lcom/sec/internal/tapi/service/provider/FtProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    .line 41
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->sUriMatcher:Landroid/content/UriMatcher;

    .line 43
    sget-object v0, Lcom/gsma/services/rcs/filetransfer/FileTransferLog;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->AUTHORITY:Ljava/lang/String;

    .line 49
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->AUTHORITY:Ljava/lang/String;

    const-string v2, "filetransfer"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 50
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->sUriMatcher:Landroid/content/UriMatcher;

    sget-object v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->AUTHORITY:Ljava/lang/String;

    const-string v2, "filetransfer/#"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 51
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method

.method private buildMessagesCursor(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 101
    const/4 v0, 0x0

    .line 102
    .local v0, "idString":Ljava/lang/String;
    if-eqz p1, :cond_0

    .line 103
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 104
    if-nez v0, :cond_0

    .line 105
    sget-object v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string v2, "buildMessageCursor: No last segment."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    const/4 v1, 0x0

    return-object v1

    .line 109
    :cond_0
    move-object v2, p0

    move-object v3, v0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/tapi/service/provider/FtProvider;->fillMessageCursor(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/MatrixCursor;

    move-result-object v1

    return-object v1
.end method

.method private fillMessageCursor(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/MatrixCursor;
    .locals 21
    .param p1, "idString"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 114
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "ft_id"

    if-eqz v2, :cond_1

    .line 115
    invoke-static/range {p3 .. p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ft_id = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .end local p3    # "selection":Ljava/lang/String;
    .local v0, "selection":Ljava/lang/String;
    goto :goto_0

    .line 118
    .end local v0    # "selection":Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v4, p3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") AND "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " = "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .end local p3    # "selection":Ljava/lang/String;
    .restart local v0    # "selection":Ljava/lang/String;
    goto :goto_0

    .line 114
    .end local v0    # "selection":Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    :cond_1
    move-object/from16 v4, p3

    .line 122
    .end local p3    # "selection":Ljava/lang/String;
    .local v4, "selection":Ljava/lang/String;
    :goto_0
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " soyeon : selection : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " idString:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 123
    iget-object v0, v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    move-object/from16 v5, p2

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    invoke-virtual {v0, v5, v4, v6, v7}, Lcom/sec/internal/ims/im/ImCache;->queryFtMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 126
    .local v8, "cursorDb":Landroid/database/Cursor;
    if-eqz v8, :cond_17

    :try_start_0
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-nez v0, :cond_2

    move-object/from16 p3, v4

    goto/16 :goto_c

    .line 132
    :cond_2
    invoke-interface {v8}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 133
    .local v10, "columnNames":[Ljava/lang/String;
    new-instance v0, Landroid/database/MatrixCursor;

    invoke-direct {v0, v10}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    move-object v11, v0

    .line 134
    .local v11, "cursor":Landroid/database/MatrixCursor;
    :goto_1
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 135
    invoke-virtual {v11}, Landroid/database/MatrixCursor;->newRow()Landroid/database/MatrixCursor$RowBuilder;

    move-result-object v0

    move-object v12, v0

    .line 136
    .local v12, "rowBuilder":Landroid/database/MatrixCursor$RowBuilder;
    array-length v13, v10

    const/4 v15, 0x0

    :goto_2
    if-ge v15, v13, :cond_15

    aget-object v0, v10, v15

    move-object/from16 p3, v0

    .line 137
    .local p3, "columnName":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "columnName : "

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v9, p3

    .end local p3    # "columnName":Ljava/lang/String;
    .local v9, "columnName":Ljava/lang/String;
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-interface {v8, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    move v14, v0

    .line 139
    .local v14, "columnIndex":I
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 p3, v4

    .end local v4    # "selection":Ljava/lang/String;
    .local p3, "selection":Ljava/lang/String;
    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "columnType : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getType(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", columnValue : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 139
    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    const-string/jumbo v0, "state"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 144
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 145
    .local v0, "statusAndDirection":Ljava/lang/String;
    invoke-virtual {v1, v0}, Lcom/sec/internal/tapi/service/provider/FtProvider;->transState(Ljava/lang/String;)I

    move-result v4

    .line 146
    .local v4, "status":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 147
    nop

    .end local v0    # "statusAndDirection":Ljava/lang/String;
    .end local v4    # "status":I
    goto/16 :goto_b

    :cond_3
    const-string/jumbo v0, "reason_code"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 148
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 149
    .local v0, "cancelReason":I
    nop

    .line 151
    invoke-static {v0}, Lcom/sec/internal/ims/im/CancelReason;->valueOf(I)Lcom/sec/internal/ims/im/CancelReason;

    move-result-object v4

    .line 149
    invoke-static {v4}, Lcom/sec/internal/tapi/service/api/FileTransferingServiceImpl;->FtCancelReasonTranslator(Lcom/sec/internal/ims/im/CancelReason;)Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;

    move-result-object v4

    .line 152
    .local v4, "reasonCode":Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;
    invoke-virtual {v4}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;->ordinal()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 153
    nop

    .end local v0    # "cancelReason":I
    .end local v4    # "reasonCode":Lcom/gsma/services/rcs/filetransfer/FileTransfer$ReasonCode;
    goto/16 :goto_b

    :cond_4
    const-string/jumbo v0, "read_status"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 154
    invoke-static {}, Lcom/sec/internal/ims/im/MessageBase$Status;->values()[Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v0

    invoke-interface {v8, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    aget-object v0, v0, v4

    .line 156
    .local v0, "get_status":Lcom/sec/internal/ims/im/MessageBase$Status;
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v4, v0, :cond_5

    .line 157
    sget-object v4, Lcom/gsma/services/rcs/RcsService$ReadStatus;->READ:Lcom/gsma/services/rcs/RcsService$ReadStatus;

    invoke-virtual {v4}, Lcom/gsma/services/rcs/RcsService$ReadStatus;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    goto :goto_3

    .line 159
    :cond_5
    sget-object v4, Lcom/gsma/services/rcs/RcsService$ReadStatus;->UNREAD:Lcom/gsma/services/rcs/RcsService$ReadStatus;

    invoke-virtual {v4}, Lcom/gsma/services/rcs/RcsService$ReadStatus;->ordinal()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 161
    .end local v0    # "get_status":Lcom/sec/internal/ims/im/MessageBase$Status;
    :goto_3
    goto/16 :goto_b

    :cond_6
    const-string v0, "fileicon_mime_type"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 162
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 163
    .local v0, "fileIconPath":Ljava/lang/String;
    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/FileUtils;->getContentTypeFromFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 164
    .local v4, "fileIconMimeType":Ljava/lang/String;
    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 165
    nop

    .end local v0    # "fileIconPath":Ljava/lang/String;
    .end local v4    # "fileIconMimeType":Ljava/lang/String;
    goto/16 :goto_b

    :cond_7
    const-string v0, "file_expiration"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "fileicon_expiration"

    .line 166
    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    goto/16 :goto_6

    .line 186
    :cond_8
    const-string v0, "expired_delivery"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_a

    .line 187
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v17

    .line 188
    .local v17, "delivery_time":J
    const-wide/16 v19, 0x0

    cmp-long v0, v17, v19

    if-lez v0, :cond_9

    goto :goto_4

    :cond_9
    const/4 v4, 0x0

    :goto_4
    move v0, v4

    .line 189
    .local v0, "expired_delivery":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 190
    nop

    .end local v0    # "expired_delivery":I
    .end local v17    # "delivery_time":J
    goto/16 :goto_b

    :cond_a
    const-string v0, "fileicon"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 191
    const/4 v4, 0x0

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    goto/16 :goto_b

    .line 192
    :cond_b
    const-string v0, "file"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x4

    if-eqz v0, :cond_d

    .line 193
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 194
    .local v0, "filePath":Ljava/lang/String;
    const-string v4, ".tmp"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 195
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    move-object v0, v4

    goto :goto_5

    .line 194
    :cond_c
    const/4 v5, 0x0

    .line 197
    :goto_5
    sget-object v4, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "deal with file, add file://, result : file://"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "file://"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 199
    nop

    .end local v0    # "filePath":Ljava/lang/String;
    goto/16 :goto_b

    .line 200
    :cond_d
    const/4 v1, 0x0

    invoke-interface {v8, v14}, Landroid/database/Cursor;->getType(I)I

    move-result v0

    .line 201
    .local v0, "columnType":I
    if-eq v0, v4, :cond_11

    const/4 v4, 0x2

    if-eq v0, v4, :cond_10

    const/4 v4, 0x3

    if-eq v0, v4, :cond_f

    if-eq v0, v5, :cond_e

    .line 216
    const/4 v4, 0x0

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    goto/16 :goto_b

    .line 212
    :cond_e
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 213
    goto/16 :goto_b

    .line 206
    :cond_f
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 207
    goto/16 :goto_b

    .line 209
    :cond_10
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 210
    goto :goto_b

    .line 203
    :cond_11
    invoke-interface {v8, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v12, v4}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 204
    goto :goto_b

    .line 165
    .end local v0    # "columnType":I
    :cond_12
    const/4 v1, 0x0

    .line 167
    :goto_6
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v4, v0

    .line 168
    .local v4, "cache":Lcom/sec/internal/ims/im/ImCache;
    const/4 v5, 0x0

    .line 169
    .local v5, "msg":Lcom/sec/internal/ims/im/FtMessage;
    const/16 v16, -0x1

    .line 171
    .local v16, "id":I
    if-eqz v2, :cond_13

    .line 172
    :try_start_2
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    move/from16 v16, v0

    .end local v16    # "id":I
    .local v0, "id":I
    goto :goto_7

    .line 176
    .end local v0    # "id":I
    .restart local v16    # "id":I
    :catch_0
    move-exception v0

    goto :goto_8

    .line 174
    :cond_13
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move/from16 v16, v0

    .line 177
    :goto_7
    move/from16 v0, v16

    goto :goto_9

    .line 176
    :goto_8
    move/from16 v0, v16

    .line 178
    .end local v16    # "id":I
    .restart local v0    # "id":I
    :goto_9
    :try_start_3
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImCache;->getFtMessage(I)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v16

    move-object/from16 v5, v16

    .line 179
    if-eqz v5, :cond_14

    .line 180
    sget-object v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    move/from16 v17, v0

    .end local v0    # "id":I
    .local v17, "id":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FILE_EXPIRATION:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMessage;->getFileExpire()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMessage;->getFileExpire()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    goto :goto_a

    .line 183
    .end local v17    # "id":I
    .restart local v0    # "id":I
    :cond_14
    move/from16 v17, v0

    .end local v0    # "id":I
    .restart local v17    # "id":I
    const-string v0, ""

    invoke-virtual {v12, v0}, Landroid/database/MatrixCursor$RowBuilder;->add(Ljava/lang/Object;)Landroid/database/MatrixCursor$RowBuilder;

    .line 184
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FILE_EXPIRATION:null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 186
    .end local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v5    # "msg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v17    # "id":I
    :goto_a
    nop

    .line 136
    .end local v9    # "columnName":Ljava/lang/String;
    .end local v14    # "columnIndex":I
    :goto_b
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    move-object/from16 v4, p3

    goto/16 :goto_2

    .end local p3    # "selection":Ljava/lang/String;
    .local v4, "selection":Ljava/lang/String;
    :cond_15
    move-object/from16 p3, v4

    .line 221
    .end local v4    # "selection":Ljava/lang/String;
    .end local v12    # "rowBuilder":Landroid/database/MatrixCursor$RowBuilder;
    .restart local p3    # "selection":Ljava/lang/String;
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p2

    goto/16 :goto_1

    .line 222
    .end local p3    # "selection":Ljava/lang/String;
    .restart local v4    # "selection":Ljava/lang/String;
    :cond_16
    move-object/from16 p3, v4

    .line 223
    .end local v4    # "selection":Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 222
    return-object v11

    .line 123
    .end local v10    # "columnNames":[Ljava/lang/String;
    .end local v11    # "cursor":Landroid/database/MatrixCursor;
    .end local p3    # "selection":Ljava/lang/String;
    .restart local v4    # "selection":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 p3, v4

    move-object v1, v0

    .end local v4    # "selection":Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    goto :goto_d

    .line 126
    .end local p3    # "selection":Ljava/lang/String;
    .restart local v4    # "selection":Ljava/lang/String;
    :cond_17
    move-object/from16 p3, v4

    .line 127
    .end local v4    # "selection":Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    :goto_c
    :try_start_4
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "buildMessageCursor: Message not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 128
    nop

    .line 223
    if-eqz v8, :cond_18

    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 128
    :cond_18
    const/4 v1, 0x0

    return-object v1

    .line 123
    :catchall_1
    move-exception v0

    move-object v1, v0

    .end local v8    # "cursorDb":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/provider/FtProvider;
    .end local p1    # "idString":Ljava/lang/String;
    .end local p2    # "projection":[Ljava/lang/String;
    .end local p3    # "selection":Ljava/lang/String;
    .end local p4    # "selectionArgs":[Ljava/lang/String;
    .end local p5    # "sortOrder":Ljava/lang/String;
    :goto_d
    :try_start_5
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 223
    .restart local v8    # "cursorDb":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/provider/FtProvider;
    .restart local p1    # "idString":Ljava/lang/String;
    .restart local p2    # "projection":[Ljava/lang/String;
    .restart local p3    # "selection":Ljava/lang/String;
    .restart local p4    # "selectionArgs":[Ljava/lang/String;
    .restart local p5    # "sortOrder":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v8, :cond_19

    :try_start_6
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_e

    :catchall_3
    move-exception v0

    move-object v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_19
    :goto_e
    throw v2
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 55
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;

    .line 60
    const/4 v0, 0x0

    return-object v0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 65
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public onCreate()Z
    .locals 2

    .line 70
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FtProvider : onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/provider/FtProvider;->mCache:Lcom/sec/internal/ims/im/ImCache;

    .line 72
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 78
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string v1, "FtProvider : query()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    sget-object v0, Lcom/sec/internal/tapi/service/provider/FtProvider;->sUriMatcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    .line 80
    .local v0, "uriKind":I
    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 89
    sget-object v1, Lcom/sec/internal/tapi/service/provider/FtProvider;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "return null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    const/4 v1, 0x0

    return-object v1

    .line 84
    :cond_0
    invoke-direct/range {p0 .. p5}, Lcom/sec/internal/tapi/service/provider/FtProvider;->buildMessagesCursor(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1

    .line 82
    :cond_1
    const/4 v3, 0x0

    move-object v2, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/tapi/service/provider/FtProvider;->buildMessagesCursor(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method public transState(Ljava/lang/String;)I
    .locals 6
    .param p1, "statusAndDirection"    # Ljava/lang/String;

    .line 229
    const/4 v0, -0x1

    .line 230
    .local v0, "state":I
    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 231
    .local v1, "strArr":[Ljava/lang/String;
    array-length v2, v1

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 232
    return v0

    .line 234
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImDirection;->values()[Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    const/4 v4, 0x1

    aget-object v5, v1, v4

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    aget-object v2, v2, v5

    .line 235
    .local v2, "direction":Lcom/sec/internal/ims/im/ImDirection;
    const/4 v5, 0x0

    aget-object v5, v1, v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 237
    .local v5, "stateId":I
    if-eqz v5, :cond_4

    if-eq v5, v4, :cond_4

    if-eq v5, v3, :cond_3

    const/4 v3, 0x3

    if-eq v5, v3, :cond_2

    const/4 v3, 0x4

    if-eq v5, v3, :cond_1

    const/4 v3, 0x6

    if-eq v5, v3, :cond_4

    const/4 v3, 0x7

    if-eq v5, v3, :cond_1

    const/16 v3, 0x9

    if-eq v5, v3, :cond_4

    .line 259
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->FAILED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    goto :goto_0

    .line 256
    :cond_1
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ABORTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    .line 257
    goto :goto_0

    .line 252
    :cond_2
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->TRANSFERRED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    .line 253
    goto :goto_0

    .line 249
    :cond_3
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->STARTED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    .line 250
    goto :goto_0

    .line 242
    :cond_4
    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v2, :cond_5

    .line 243
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INVITED:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    goto :goto_0

    .line 244
    :cond_5
    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v3, v2, :cond_6

    .line 245
    sget-object v3, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->INITIATING:Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/filetransfer/FileTransfer$State;->ordinal()I

    move-result v0

    .line 262
    :cond_6
    :goto_0
    return v0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 95
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
