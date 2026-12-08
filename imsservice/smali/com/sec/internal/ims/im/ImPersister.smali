.class public Lcom/sec/internal/ims/im/ImPersister;
.super Ljava/lang/Object;
.source "ImPersister.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;,
        Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    }
.end annotation


# static fields
.field private static final CHAT_MESSAGE_VIEW:Ljava/lang/String; = "chatmessageview"

.field private static final CLOUD_MESSAGE_PROVIDER_NAME:Ljava/lang/String; = "com.samsung.rcs.cmstore"

.field private static final CREATE_CHAT_MESSAGE_VIEW:Ljava/lang/String; = "CREATE VIEW IF NOT EXISTS chatmessageview AS SELECT _id,_id AS msg_id,chat_id AS chat_id,replace(remote_uri, \'tel:\', \'\') AS contact,body AS content,inserted_timestamp AS timestamp,sent_timestamp AS timestamp_sent,delivered_timestamp AS timestamp_delivered,displayed_timestamp AS timestamp_displayed,content_type AS mime_type,status AS status,null AS reason_code,status AS read_status,direction AS direction,delivered_timestamp AS expired_delivery FROM message WHERE is_filetransfer = 0 AND message_type < 3"

.field private static final CREATE_FILETRANSFER_VIEW:Ljava/lang/String; = "CREATE VIEW IF NOT EXISTS filetransferview AS SELECT _id,_id AS ft_id,chat_id AS chat_id,replace(remote_uri, \'tel:\', \'\') AS contact,file_path AS file,file_name AS filename,content_type AS mime_type,thumbnail_path AS fileicon,thumbnail_path AS fileicon_mime_type,direction AS direction,file_size AS filesize,bytes_transf AS transferred,inserted_timestamp AS timestamp,sent_timestamp AS timestamp_sent,delivered_timestamp AS timestamp_delivered,displayed_timestamp AS timestamp_displayed,state||\';\'||direction AS state,reason AS reason_code,status AS read_status,null AS file_expiration,null AS fileicon_expiration,delivered_timestamp AS expired_delivery FROM message WHERE is_filetransfer = 1"

.field private static final CREATE_IMDNRECROUTE_TABLE:Ljava/lang/String; = "CREATE TABLE imdnrecroute(_id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT,uri TEXT,alias TEXT);"

.field private static final CREATE_MESSAGE_TABLE:Ljava/lang/String; = "CREATE TABLE message(_id INTEGER PRIMARY KEY AUTOINCREMENT,is_filetransfer INTEGER,direction INTEGER,chat_id TEXT NOT NULL,remote_uri TEXT,sender_alias TEXT,content_type TEXT,inserted_timestamp LONG,ext_info TEXT,body TEXT,suggestion TEXT,notification_disposition_mask INTEGER,notification_status INTEGER DEFAULT 0,disposition_notification_status INTEGER DEFAULT 0,sent_timestamp LONG,delivered_timestamp LONG,displayed_timestamp LONG,message_type INTEGER,message_isslm INTEGER,status INTEGER,not_displayed_counter INTEGER,imdn_message_id TEXT, imdn_original_to TEXT, conversation_id TEXT, contribution_id TEXT, file_path TEXT,file_name TEXT,file_size LONG,file_transfer_id TEXT,state INTEGER,reason INTEGER,bytes_transf LONG,ft_status INTEGER,thumbnail_path TEXT,is_resumable INTEGER,transfer_mech INTEGER DEFAULT 0,data_url TEXT,request_message_id TEXT,is_resizable INTEGER DEFAULT 0,is_broadcast_msg INTEGER DEFAULT 0,is_vm2txt_msg INTEGER DEFAULT 0,extra_ft INTEGER DEFAULT 0,flag_mask INTEGER DEFAULT 0,revocation_status INTEGER DEFAULT 0,sim_imsi TEXT DEFAULT \'\',device_id TEXT DEFAULT NULL,file_disposition INTEGER,playing_length INTEGER DEFAULT 0,maap_traffic_type TEXT DEFAULT NULL,messaging_tech INTEGER DEFAULT 0);"

.field private static final CREATE_NOTIFICATION_TABLE:Ljava/lang/String; = "CREATE TABLE notification(id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT, sender_uri TEXT,status INTEGER DEFAULT 0,timestamp LONG);"

.field private static final CREATE_PARTICIPANT_TABLE:Ljava/lang/String; = "CREATE TABLE participant(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,status INTEGER,type INTEGER,uri TEXT,alias TEXT);"

.field private static final CREATE_SESSION_TABLE:Ljava/lang/String; = "CREATE TABLE session(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,own_sim_imsi TEXT,own_group_alias TEXT,direction INTEGER, chat_type INTEGER, conversation_id TEXT, contribution_id TEXT, is_group_chat INTEGER,is_ft_group_chat INTEGER DEFAULT 1, status INTEGER,subject TEXT,is_muted INTEGER,max_participants_count INTEGER,imdn_notifications_availability INTEGER DEFAULT 1, session_uri TEXT DEFAULT NULL,is_broadcast_msg INTEGER, inserted_time_stamp LONG, preferred_uri TEXT DEFAULT NULL,is_reusable INTEGER DEFAULT 1,subject_participant TEXT DEFAULT NULL,subject_timestamp LONG,icon_path TEXT DEFAULT NULL,icon_participant TEXT DEFAULT NULL,icon_timestamp LONG,icon_uri TEXT DEFAULT NULL,sim_imsi TEXT DEFAULT NULL,is_chatbot_role INTEGER DEFAULT 0);"

.field private static final DATABASE_NAME:Ljava/lang/String; = "rcsim.db"

.field private static final DATABASE_VERSION:I = 0x1a

.field private static final FILETRANSFER_VIEW:Ljava/lang/String; = "filetransferview"

.field private static final IMDNRECROUTE_TABLE:Ljava/lang/String; = "imdnrecroute"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MESSAGE_TABLE:Ljava/lang/String; = "message"

.field private static final NOTIFICATION_TABLE:Ljava/lang/String; = "notification"

.field private static final PARTICIPANT_TABLE:Ljava/lang/String; = "participant"

.field private static final SESSION_TABLE:Ljava/lang/String; = "session"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

.field private final mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private final mResolver:Landroid/content/ContentResolver;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 947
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

    .line 62
    const-class v0, Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/im/ImModule;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "imServiceModule"    # Lcom/sec/internal/ims/im/ImModule;

    .line 671
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 672
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ImPersister create"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 673
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImPersister;->mContext:Landroid/content/Context;

    .line 674
    iput-object p2, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 675
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mResolver:Landroid/content/ContentResolver;

    .line 676
    new-instance v0, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    .line 678
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImPersister;->clearDeletedParticipants()V

    .line 679
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImPersister;->closeDB()V

    .line 680
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 61
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private clearDeletedParticipants()V
    .locals 3

    .line 2653
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "status in ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 2654
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/ImParticipant$Status;->FAILED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 2655
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2656
    .local v0, "inWhere":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v1

    const-string/jumbo v2, "remove_failed_participant_groupchat"

    invoke-interface {v1, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2657
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "status = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/ImParticipant$Status;->DECLINED:Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 2658
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2660
    :cond_0
    const-string/jumbo v1, "participant"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 2661
    return-void
.end method

.method private delete(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .param p1, "table"    # Ljava/lang/String;
    .param p2, "where"    # Ljava/lang/String;

    .line 903
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 907
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 908
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 911
    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {v0, p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 912
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 919
    :goto_0
    nop

    :goto_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 920
    goto :goto_2

    .line 919
    :catchall_0
    move-exception v1

    goto :goto_3

    .line 916
    :catch_0
    move-exception v1

    .line 917
    .local v1, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQL exception while delete. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 919
    nop

    .end local v1    # "e":Landroid/database/SQLException;
    goto :goto_1

    .line 913
    :catch_1
    move-exception v1

    .line 914
    .local v1, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteOutOfMemoryException while delete. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 915
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImModule;->notifyDeviceOutOfMemory()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v1    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_0

    .line 921
    :goto_2
    return-void

    .line 919
    :goto_3
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v1

    .line 904
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_2
    move-exception v0

    .line 905
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    return-void
.end method

.method private deleteImdnRecRoute(I)V
    .locals 2
    .param p1, "messageId"    # I

    .line 1721
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1722
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1723
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->deleteImdnRecRoute(Ljava/util/List;)V

    .line 1724
    return-void
.end method

.method private deleteImdnRecRoute(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1727
    .local p1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\', \'"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1728
    .local v0, "idString":Ljava/lang/String;
    const-string v1, "imdn_message_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 1731
    .local v3, "projection":[Ljava/lang/String;
    new-instance v1, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v1}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 1732
    .local v1, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v2, "message"

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1733
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message_id in ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") OR ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "message_id"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " = 0 AND "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "imdn_id"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id in ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1736
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->buildQuery([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "))"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1740
    .local v2, "where":Ljava/lang/String;
    const-string v4, "imdnrecroute"

    invoke-direct {p0, v4, v2}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1741
    return-void
.end method

.method private deleteMessageNotification(I)V
    .locals 2
    .param p1, "messageId"    # I

    .line 1698
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1699
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1700
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessageNotification(Ljava/util/List;)V

    .line 1701
    return-void
.end method

.method private deleteMessageNotification(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1704
    .local p1, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\', \'"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1705
    .local v0, "idString":Ljava/lang/String;
    const-string v1, "imdn_message_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v3

    .line 1708
    .local v3, "projection":[Ljava/lang/String;
    new-instance v1, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v1}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 1709
    .local v1, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v2, "message"

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1710
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message_id in ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") OR ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "message_id"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " = 0 AND "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "imdn_id"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " in ("

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "_id in ("

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1713
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    invoke-virtual/range {v2 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->buildQuery([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "))"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1717
    .local v2, "where":Ljava/lang/String;
    const-string v4, "notification"

    invoke-direct {p0, v4, v2}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1718
    return-void
.end method

.method private deleteParticipant(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 2
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1445
    .local v0, "where":Ljava/lang/String;
    const-string/jumbo v1, "participant"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1446
    return-void
.end method

.method private deleteSession(Lcom/sec/internal/ims/im/ChatData;)V
    .locals 3
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 1134
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1136
    .local v0, "where":Ljava/lang/String;
    const-string/jumbo v1, "session"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1137
    return-void
.end method

.method private endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 1486
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1492
    :goto_0
    goto :goto_1

    .line 1490
    :catch_0
    move-exception v0

    .line 1491
    .local v0, "e":Landroid/database/SQLException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLException while endTransaction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1487
    .end local v0    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v0

    .line 1488
    .local v0, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v2, "SQLiteOutOfMemoryException endTransaction"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1489
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImModule;->notifyDeviceOutOfMemory()V

    .end local v0    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_0

    .line 1493
    :goto_1
    return-void
.end method

.method private insertImdnRecRoute(Ljava/util/Collection;I)V
    .locals 9
    .param p2, "messageId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;I)V"
        }
    .end annotation

    .line 1514
    .local p1, "imdnRecRoutes":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1518
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1520
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1522
    :try_start_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    .line 1523
    .local v2, "imdnRecRoute":Lcom/sec/internal/ims/im/ImImdnRecRoute;
    invoke-virtual {v2, p2}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->setMessageId(I)V

    .line 1524
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImPersister;->makeImdnRecRouteRow(Lcom/sec/internal/ims/im/ImImdnRecRoute;)Landroid/content/ContentValues;

    move-result-object v3

    .line 1525
    .local v3, "cv":Landroid/content/ContentValues;
    const-string v4, "imdnrecroute"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v4

    .line 1526
    .local v4, "rowId":J
    const-wide/16 v6, -0x1

    cmp-long v6, v4, v6

    if-eqz v6, :cond_0

    .line 1527
    sget-object v6, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Set imdnrecroute id "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1528
    long-to-int v6, v4

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->setId(I)V

    goto :goto_1

    .line 1530
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v7, "SQL exception while inserting a imdnrecroute."

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1532
    .end local v2    # "imdnRecRoute":Lcom/sec/internal/ims/im/ImImdnRecRoute;
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v4    # "rowId":J
    :goto_1
    goto :goto_0

    .line 1533
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1535
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1536
    nop

    .line 1537
    return-void

    .line 1535
    :catchall_0
    move-exception v1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v1

    .line 1515
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v0

    .line 1516
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1517
    return-void
.end method

.method private insertMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 7
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1569
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1573
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1577
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1579
    const/4 v1, 0x0

    .line 1580
    .local v1, "cv":Landroid/content/ContentValues;
    instance-of v2, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v2, :cond_0

    .line 1581
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/ImMessage;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImPersister;->makeImMessageRow(Lcom/sec/internal/ims/im/ImMessage;)Landroid/content/ContentValues;

    move-result-object v1

    goto :goto_0

    .line 1582
    :cond_0
    instance-of v2, p1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_1

    .line 1583
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImPersister;->makeFtMessageRow(Lcom/sec/internal/ims/im/FtMessage;)Landroid/content/ContentValues;

    move-result-object v1

    .line 1585
    :cond_1
    :goto_0
    if-nez v1, :cond_2

    .line 1586
    return-void

    .line 1589
    :cond_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1591
    :try_start_1
    const-string v2, "message"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 1592
    .local v2, "rowId":J
    const-wide/16 v4, -0x1

    cmp-long v4, v2, v4

    if-eqz v4, :cond_3

    .line 1593
    sget-object v4, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Set message id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1594
    long-to-int v4, v2

    invoke-virtual {p1, v4}, Lcom/sec/internal/ims/im/MessageBase;->setId(I)V

    .line 1595
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_1

    .line 1597
    :cond_3
    sget-object v4, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v5, "SQL exception while inserting a message."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1600
    .end local v2    # "rowId":J
    :goto_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1601
    nop

    .line 1602
    return-void

    .line 1600
    :catchall_0
    move-exception v2

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 1574
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "cv":Landroid/content/ContentValues;
    :catch_0
    move-exception v0

    .line 1575
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1576
    return-void
.end method

.method private insertMessageNotification(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 10
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1607
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1611
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1613
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1615
    nop

    .line 1616
    :try_start_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    .line 1615
    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->queryParticipantSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    .line 1617
    .local v1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1618
    .local v3, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    nop

    .line 1619
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1618
    invoke-direct {p0, p1, v4}, Lcom/sec/internal/ims/im/ImPersister;->makeMessageNotificationRow(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;)Landroid/content/ContentValues;

    move-result-object v4

    .line 1620
    .local v4, "cv":Landroid/content/ContentValues;
    const-string v5, "notification"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v5

    .line 1621
    .local v5, "rowId":J
    const-wide/16 v7, -0x1

    cmp-long v7, v5, v7

    if-eqz v7, :cond_0

    .line 1622
    sget-object v7, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Set Notification sender_uri "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1623
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1622
    invoke-static {v7, v8}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1625
    :cond_0
    sget-object v7, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v8, "SQL exception while inserting a notification."

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1627
    .end local v3    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    .end local v4    # "cv":Landroid/content/ContentValues;
    .end local v5    # "rowId":J
    :goto_1
    goto :goto_0

    .line 1628
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1630
    .end local v1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1631
    nop

    .line 1632
    return-void

    .line 1630
    :catchall_0
    move-exception v1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v1

    .line 1608
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v0

    .line 1609
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1610
    return-void
.end method

.method private insertParticipant(Ljava/util/Collection;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1409
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1413
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1415
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1417
    :try_start_1
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1418
    .local v2, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-static {v2}, Lcom/sec/internal/ims/im/ImPersister;->makeParticipantRow(Lcom/sec/internal/ims/im/ImParticipant;)Landroid/content/ContentValues;

    move-result-object v3

    .line 1419
    .local v3, "cv":Landroid/content/ContentValues;
    const-string/jumbo v4, "participant"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v4

    .line 1420
    .local v4, "rowId":J
    const-wide/16 v6, -0x1

    cmp-long v6, v4, v6

    if-eqz v6, :cond_0

    .line 1421
    sget-object v6, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Set participant id "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1422
    long-to-int v6, v4

    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/im/ImParticipant;->setId(I)V

    goto :goto_1

    .line 1424
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v7, "SQL exception while inserting a participant."

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1426
    .end local v2    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    .end local v3    # "cv":Landroid/content/ContentValues;
    .end local v4    # "rowId":J
    :goto_1
    goto :goto_0

    .line 1427
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1429
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1430
    nop

    .line 1431
    return-void

    .line 1429
    :catchall_0
    move-exception v1

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v1

    .line 1410
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v0

    .line 1411
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1412
    return-void
.end method

.method private makeFtMessage(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/FtMessage;
    .locals 13
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 2547
    const-string/jumbo v0, "transfer_mech"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 2549
    .local v0, "mech":I
    nop

    .line 2550
    const-string v1, "direction"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 2549
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImDirection;->fromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    .line 2551
    .local v2, "direction":Lcom/sec/internal/ims/im/ImDirection;
    const-string/jumbo v3, "remote_uri"

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2552
    .local v3, "uriStr":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const-string/jumbo v5, "sim_imsi"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v4

    .line 2555
    .local v4, "phoneId":I
    if-nez v0, :cond_0

    .line 2556
    invoke-static {}, Lcom/sec/internal/ims/im/FtMsrpMessage;->builder()Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    move-result-object v6

    .local v6, "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    goto :goto_0

    .line 2557
    .end local v6    # "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v6, :cond_1

    .line 2558
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->builder()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    move-result-object v6

    .restart local v6    # "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    goto :goto_0

    .line 2560
    .end local v6    # "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->builder()Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    move-result-object v6

    .line 2563
    .restart local v6    # "builder":Lcom/sec/internal/ims/im/FtMessage$Builder;, "Lcom/sec/internal/ims/im/FtMessage$Builder<*>;"
    :goto_0
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6, v7}, Lcom/sec/internal/ims/im/FtMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2564
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2565
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2566
    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2567
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v7

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2568
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2569
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImModule;->getThumbnailTool()Lcom/sec/internal/ims/util/ThumbnailTool;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->thumbnailTool(Lcom/sec/internal/ims/util/ThumbnailTool;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2570
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2571
    const-string v8, "_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->id(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2574
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    .line 2573
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Lcom/sec/internal/ims/im/ImDirection;->fromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    .line 2572
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/im/FtMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2575
    const-string v7, "chat_id"

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/im/FtMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2576
    const/4 v7, 0x0

    if-eqz v3, :cond_2

    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    goto :goto_1

    :cond_2
    move-object v8, v7

    :goto_1
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2577
    const-string/jumbo v8, "sender_alias"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2578
    const-string v8, "content_type"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2580
    const-string/jumbo v8, "sent_timestamp"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 2579
    invoke-virtual {v1, v8, v9}, Lcom/sec/internal/ims/im/FtMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2582
    const-string v8, "inserted_timestamp"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 2581
    invoke-virtual {v1, v8, v9}, Lcom/sec/internal/ims/im/FtMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2584
    const-string v8, "delivered_timestamp"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 2583
    invoke-virtual {v1, v8, v9}, Lcom/sec/internal/ims/im/FtMessage$Builder;->deliveredTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2586
    const-string v8, "displayed_timestamp"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    .line 2585
    invoke-virtual {v1, v8, v9}, Lcom/sec/internal/ims/im/FtMessage$Builder;->displayedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2588
    const-string v8, "message_type"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2587
    invoke-static {v8}, Lcom/sec/internal/ims/im/MessageBase$Type;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2590
    const-string v8, "message_isslm"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v8, v10, :cond_3

    move v8, v10

    goto :goto_2

    :cond_3
    move v8, v9

    .line 2589
    :goto_2
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2591
    const-string v8, "file_path"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->filePath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2592
    const-string v8, "file_name"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->fileName(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2593
    const-string v8, "file_size"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v11, v8

    invoke-virtual {v1, v11, v12}, Lcom/sec/internal/ims/im/FtMessage$Builder;->fileSize(J)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2595
    const-string v8, "file_transfer_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 2594
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->fileTransferId(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2597
    const-string v8, "bytes_transf"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v11, v8

    .line 2596
    invoke-virtual {v1, v11, v12}, Lcom/sec/internal/ims/im/FtMessage$Builder;->transferredBytes(J)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2598
    const-string/jumbo v8, "reason"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->setCancelReason(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2600
    const-string v8, "ft_status"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2599
    invoke-static {v8}, Lcom/sec/internal/ims/im/MessageBase$Status;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2602
    const-string/jumbo v8, "thumbnail_path"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 2601
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->thumbnailPath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2604
    const-string v8, "is_resumable"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2603
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->setResumableOptions(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2605
    const-string v8, "imdn_message_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2607
    const-string v8, "imdn_original_to"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 2606
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2609
    const-string v8, "notification_disposition_mask"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 2608
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/sec/internal/ims/im/NotificationStatus;->decode(I)Ljava/util/Set;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2611
    const-string v8, "notification_status"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 2610
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/sec/internal/ims/im/NotificationStatus;->fromId(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->notificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2613
    const-string v8, "disposition_notification_status"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 2612
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/sec/internal/ims/im/NotificationStatus;->fromId(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->desiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2614
    const-string/jumbo v8, "state"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2616
    const-string v8, "not_displayed_counter"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2615
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2618
    const-string/jumbo v8, "request_message_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 2617
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2621
    const-string v8, "is_resizable"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v10, :cond_4

    move v8, v10

    goto :goto_3

    :cond_4
    move v8, v9

    .line 2619
    :goto_3
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->isResizable(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2623
    const-string v8, "is_broadcast_msg"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v10, :cond_5

    move v8, v10

    goto :goto_4

    :cond_5
    move v8, v9

    .line 2622
    :goto_4
    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2624
    const-string v8, "body"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    iget-object v8, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2625
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2627
    const-string v8, "extra_ft"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v10, :cond_6

    move v9, v10

    .line 2626
    :cond_6
    invoke-virtual {v1, v9}, Lcom/sec/internal/ims/im/FtMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2628
    const-string v8, "conversation_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2629
    const-string v8, "contribution_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2630
    const-string v8, "device_id"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2631
    const-string v8, "flag_mask"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->flagMask(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2633
    const-string/jumbo v8, "revocation_status"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2632
    invoke-static {v8}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/sec/internal/ims/im/FtMessage$Builder;->revocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2635
    const-string v8, "file_disposition"

    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    invoke-interface {p1, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_7

    .line 2636
    goto :goto_5

    :cond_7
    nop

    .line 2637
    invoke-interface {p1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 2636
    invoke-interface {p1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Lcom/sec/internal/ims/im/FileDisposition;->valueOf(I)Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v7

    .line 2634
    :goto_5
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/im/FtMessage$Builder;->setFileDisposition(Lcom/sec/internal/ims/im/FileDisposition;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2639
    const-string/jumbo v7, "playing_length"

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    .line 2638
    invoke-virtual {v1, v7}, Lcom/sec/internal/ims/im/FtMessage$Builder;->setPlayingLength(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v1

    .line 2640
    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/im/FtMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2641
    const-string v5, "maap_traffic_type"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/im/FtMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage$Builder;

    .line 2643
    const-string v5, "messaging_tech"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 2642
    invoke-static {v5}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/im/FtMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    .line 2645
    instance-of v1, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    if-eqz v1, :cond_8

    .line 2646
    move-object v1, v6

    check-cast v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2647
    const-string v5, "data_url"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2646
    invoke-virtual {v1, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->dataUrl(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2649
    :cond_8
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/FtMessage$Builder;->build()Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v1

    return-object v1
.end method

.method private makeFtMessageRow(Lcom/sec/internal/ims/im/FtMessage;)Landroid/content/ContentValues;
    .locals 3
    .param p1, "message"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 1808
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1810
    .local v0, "cv":Landroid/content/ContentValues;
    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_filetransfer"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1811
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "direction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1812
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1813
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1814
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1813
    :goto_0
    const-string/jumbo v2, "remote_uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1815
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sender_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1816
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getContentType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "content_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1817
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getInsertedTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "inserted_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1818
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDeliveredTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "delivered_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1819
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getExtInfo()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1820
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getExtInfo()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ext_info"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1822
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFilePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1823
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1824
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "file_size"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1825
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1826
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileDisposition()Lcom/sec/internal/ims/im/FileDisposition;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FileDisposition;->toInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "file_disposition"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1828
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getPlayingLength()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "playing_length"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1829
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFileTransferId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "file_transfer_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1830
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "state"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1831
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getReasonId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "reason"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1832
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferredBytes()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "bytes_transf"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1833
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ft_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1834
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getThumbnailPath()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "thumbnail_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1835
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getResumableOptionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_resumable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1836
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getTransferMech()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "transfer_mech"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1837
    instance-of v1, p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-eqz v1, :cond_3

    .line 1838
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->getDataUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "data_url"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1840
    :cond_3
    nop

    .line 1841
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDispositionNotification()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->encode(Ljava/util/Set;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1840
    const-string v2, "notification_disposition_mask"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1842
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1843
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDesiredNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    .line 1844
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 1843
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "disposition_notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1845
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imdn_message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1846
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getIsSlmSvcMsg()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "message_isslm"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1847
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDisplayedTimestamp()Ljava/lang/Long;

    move-result-object v1

    const-string v2, "displayed_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1848
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getNotDisplayedCounter()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "not_displayed_counter"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1849
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "request_message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1850
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getIsResizable()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "is_resizable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1851
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getBody()Ljava/lang/String;

    move-result-object v1

    const-string v2, "body"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1852
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getSentTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sent_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1853
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "message_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1854
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->isBroadcastMsg()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_broadcast_msg"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1855
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getExtraFt()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "extra_ft"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1856
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getConversationId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "conversation_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1857
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getContributionId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "contribution_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1858
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1859
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getFlagMask()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "flag_mask"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1860
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "revocation_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1861
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getOwnIMSI()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sim_imsi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1862
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "maap_traffic_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1863
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getMessagingTech()Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "messaging_tech"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1865
    return-object v0
.end method

.method private makeImMessage(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 9
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 2479
    const-string/jumbo v0, "remote_uri"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 2480
    .local v0, "uriStr":Ljava/lang/String;
    const-string v1, "content_type"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2481
    .local v1, "contentType":Ljava/lang/String;
    const-string v2, "body"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 2482
    .local v2, "body":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const-string/jumbo v4, "sim_imsi"

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v3

    .line 2485
    .local v3, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2486
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2487
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2488
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2489
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2490
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2491
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2492
    const-string v6, "_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->id(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2495
    const-string v6, "direction"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 2494
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/ImDirection;->fromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v6

    .line 2493
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2496
    const-string v6, "chat_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2497
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2498
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2499
    const-string/jumbo v6, "suggestion"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->suggestion(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2500
    const-string/jumbo v6, "sender_alias"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2501
    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2503
    const-string v6, "inserted_timestamp"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 2502
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2504
    const-string/jumbo v6, "status"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/MessageBase$Status;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2506
    const-string v6, "notification_disposition_mask"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 2505
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->decode(I)Ljava/util/Set;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2508
    const-string v6, "notification_status"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 2507
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->fromId(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->notificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2510
    const-string v6, "disposition_notification_status"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 2509
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/sec/internal/ims/im/NotificationStatus;->fromId(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->desiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2512
    const-string/jumbo v6, "sent_timestamp"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 2511
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2514
    const-string v6, "delivered_timestamp"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 2513
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deliveredTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2516
    const-string v6, "displayed_timestamp"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 2515
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->displayedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2518
    const-string v6, "message_type"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 2517
    invoke-static {v6}, Lcom/sec/internal/ims/im/MessageBase$Type;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2520
    const-string v6, "message_isslm"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ne v6, v8, :cond_1

    move v6, v8

    goto :goto_1

    :cond_1
    move v6, v7

    .line 2519
    :goto_1
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2521
    const-string v6, "imdn_message_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2523
    const-string v6, "imdn_original_to"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2522
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2525
    const-string v6, "not_displayed_counter"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 2524
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2527
    const-string/jumbo v6, "request_message_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 2526
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2529
    const-string v6, "is_broadcast_msg"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-ne v6, v8, :cond_2

    move v6, v8

    goto :goto_2

    :cond_2
    move v6, v7

    .line 2528
    :goto_2
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2531
    const-string v6, "is_vm2txt_msg"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-ne v6, v8, :cond_3

    move v7, v8

    .line 2530
    :cond_3
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isVM2TextMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2532
    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2533
    const-string v6, "conversation_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2534
    const-string v6, "contribution_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2535
    const-string v6, "device_id"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2536
    const-string v6, "flag_mask"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->flagMask(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2538
    const-string/jumbo v6, "revocation_status"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 2537
    invoke-static {v6}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->revocationStatus(Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2539
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/ImMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2540
    const-string v5, "maap_traffic_type"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2542
    const-string v5, "messaging_tech"

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {p1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 2541
    invoke-static {v5}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->fromId(I)Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2543
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v4

    .line 2484
    return-object v4
.end method

.method private makeImMessageRow(Lcom/sec/internal/ims/im/ImMessage;)Landroid/content/ContentValues;
    .locals 3
    .param p1, "message"    # Lcom/sec/internal/ims/im/ImMessage;

    .line 1744
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1746
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1747
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_filetransfer"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1748
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1749
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1748
    :goto_0
    const-string/jumbo v2, "remote_uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1750
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sender_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1751
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getBody()Ljava/lang/String;

    move-result-object v1

    const-string v2, "body"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1752
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getSuggestion()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "suggestion"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1753
    nop

    .line 1754
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDispositionNotification()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->encode(Ljava/util/Set;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1753
    const-string v2, "notification_disposition_mask"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1755
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1756
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDesiredNotificationStatus()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v1

    .line 1757
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v1

    .line 1756
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "disposition_notification_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1758
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getInsertedTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "inserted_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1759
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getSentTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "sent_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1760
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDeliveredTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "delivered_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1761
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getExtInfo()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1762
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getExtInfo()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ext_info"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1764
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDisplayedTimestamp()Ljava/lang/Long;

    move-result-object v1

    const-string v2, "displayed_timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1765
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getType()Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$Type;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "message_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1766
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getIsSlmSvcMsg()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "message_isslm"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1767
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1768
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "direction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1769
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getContentType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "content_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1770
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getNotDisplayedCounter()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "not_displayed_counter"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1771
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imdn_message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1772
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getImdnOriginalTo()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imdn_original_to"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1773
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getRequestMessageId()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "request_message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1774
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->isBroadcastMsg()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_broadcast_msg"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1775
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->isVM2TextMsg()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_vm2txt_msg"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1776
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getConversationId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "conversation_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1777
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getContributionId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "contribution_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1778
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1779
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getFlagMask()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "flag_mask"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1780
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getRevocationStatus()Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "revocation_status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1781
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getOwnIMSI()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sim_imsi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1782
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getMaapTrafficType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "maap_traffic_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1783
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImMessage;->getMessagingTech()Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "messaging_tech"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1785
    return-object v0
.end method

.method private makeImdnRecRoute(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImImdnRecRoute;
    .locals 7
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 1560
    new-instance v6, Lcom/sec/internal/ims/im/ImImdnRecRoute;

    .line 1561
    const-string v0, "_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 1562
    const-string v0, "message_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 1563
    const-string v0, "imdn_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1564
    const-string/jumbo v0, "uri"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1565
    const-string v0, "alias"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/ImImdnRecRoute;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1560
    return-object v6
.end method

.method private makeImdnRecRouteRow(Lcom/sec/internal/ims/im/ImImdnRecRoute;)Landroid/content/ContentValues;
    .locals 3
    .param p1, "imdnRecRoute"    # Lcom/sec/internal/ims/im/ImImdnRecRoute;

    .line 1540
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1541
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getMessageId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1542
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getImdnMsgId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imdn_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1543
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getRecordRouteUri()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1544
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImImdnRecRoute;->getRecordRouteDispName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1545
    return-object v0
.end method

.method private makeMessageNotificationRow(Lcom/sec/internal/ims/im/MessageBase;Ljava/lang/String;)Landroid/content/ContentValues;
    .locals 3
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "sender"    # Ljava/lang/String;

    .line 1790
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1792
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "message_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1793
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "imdn_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1794
    const-string/jumbo v1, "sender_uri"

    invoke-virtual {v0, v1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1795
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getSentTimestamp()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1796
    return-object v0
.end method

.method private makeMessageNotificationUpdateRow(JI)Landroid/content/ContentValues;
    .locals 3
    .param p1, "timeStamp"    # J
    .param p3, "status"    # I

    .line 1801
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1802
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string/jumbo v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1803
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1804
    return-object v0
.end method

.method private makeParticipant(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImParticipant;
    .locals 8
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 1500
    new-instance v7, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1501
    const-string v0, "_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    .line 1502
    const-string v0, "chat_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1504
    const-string/jumbo v0, "status"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1503
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImParticipant$Status;->fromId(I)Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v3

    .line 1506
    const-string/jumbo v0, "type"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 1505
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Lcom/sec/internal/ims/im/ImParticipant$Type;->fromId(I)Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object v4

    .line 1507
    const-string/jumbo v0, "uri"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    .line 1508
    const-string v0, "alias"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(ILjava/lang/String;Lcom/sec/internal/ims/im/ImParticipant$Status;Lcom/sec/internal/ims/im/ImParticipant$Type;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)V

    .line 1500
    return-object v7
.end method

.method private static makeParticipantRow(Lcom/sec/internal/ims/im/ImParticipant;)Landroid/content/ContentValues;
    .locals 3
    .param p0, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1434
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1435
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1436
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1437
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImParticipant;->getType()Lcom/sec/internal/ims/im/ImParticipant$Type;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImParticipant$Type;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1438
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1439
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ImParticipant;->getUserAlias()Ljava/lang/String;

    move-result-object v1

    const-string v2, "alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1440
    return-object v0
.end method

.method private static makeSession(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ChatData;
    .locals 40
    .param p0, "cursor"    # Landroid/database/Cursor;

    .line 1358
    move-object/from16 v0, p0

    const-string/jumbo v1, "session_uri"

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 1359
    .local v1, "sessionUri":Ljava/lang/String;
    nop

    .line 1360
    const-string/jumbo v2, "preferred_uri"

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 1359
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1361
    .local v2, "preferredUri":Ljava/lang/String;
    const-wide/16 v29, 0x0

    .line 1362
    .local v29, "insertedTimeStamp":J
    nop

    .line 1363
    const-string/jumbo v3, "subject_participant"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1362
    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v31

    .line 1364
    .local v31, "subjectParticipant":Lcom/sec/ims/util/ImsUri;
    nop

    .line 1365
    const-string/jumbo v3, "subject_timestamp"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 1366
    .local v14, "subjectTime":J
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v14, v15}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v23, v3

    .line 1368
    .local v23, "subjectTimestamp":Ljava/util/Date;
    nop

    .line 1369
    const-string v3, "icon_participant"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1368
    invoke-static {v3}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v32

    .line 1370
    .local v32, "iconParticipant":Lcom/sec/ims/util/ImsUri;
    const-string v3, "icon_timestamp"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    .line 1371
    .local v12, "iconTime":J
    new-instance v3, Ljava/util/Date;

    invoke-direct {v3, v12, v13}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v26, v3

    .line 1373
    .local v26, "iconTimestamp":Ljava/util/Date;
    new-instance v33, Lcom/sec/internal/ims/im/ChatData;

    .line 1374
    const-string v3, "_id"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 1375
    const-string v3, "chat_id"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1376
    const-string/jumbo v3, "own_sim_imsi"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1377
    const-string/jumbo v3, "own_group_alias"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1378
    const-string v3, "chat_type"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v8

    .line 1379
    const-string/jumbo v3, "status"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/im/ChatData$State;->fromId(I)Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v9

    .line 1380
    const-string/jumbo v3, "subject"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1381
    const-string v3, "is_muted"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    const/4 v11, 0x1

    if-ne v3, v11, :cond_0

    move/from16 v17, v11

    goto :goto_0

    :cond_0
    const/16 v17, 0x0

    .line 1383
    :goto_0
    const-string v3, "max_participants_count"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 1382
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    .line 1385
    const-string v3, "direction"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 1384
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Lcom/sec/internal/ims/im/ImDirection;->fromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v19

    .line 1386
    const-string v3, "conversation_id"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    .line 1387
    const-string v3, "contribution_id"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v21

    .line 1388
    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v22

    goto :goto_1

    :cond_1
    move-object/from16 v22, v3

    .line 1389
    :goto_1
    if-eqz v2, :cond_2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    :cond_2
    move-object/from16 v24, v3

    .line 1390
    const-string v3, "is_reusable"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    if-ne v3, v11, :cond_3

    move/from16 v25, v11

    goto :goto_2

    :cond_3
    const/16 v25, 0x0

    .line 1392
    :goto_2
    const-string/jumbo v3, "sim_imsi"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v27

    .line 1394
    const-string v3, "icon_path"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v28

    .line 1396
    const-string v3, "icon_uri"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v34

    .line 1397
    const-string v3, "is_chatbot_role"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    if-ne v3, v11, :cond_4

    move/from16 v35, v11

    goto :goto_3

    :cond_4
    const/16 v35, 0x0

    :goto_3
    move-object/from16 v3, v33

    move/from16 v11, v17

    move-wide/from16 v36, v12

    .end local v12    # "iconTime":J
    .local v36, "iconTime":J
    move/from16 v12, v18

    move-object/from16 v13, v19

    move-wide/from16 v38, v14

    .end local v14    # "subjectTime":J
    .local v38, "subjectTime":J
    move-object/from16 v14, v20

    move-object/from16 v15, v21

    move-object/from16 v16, v22

    move-object/from16 v17, v24

    move/from16 v18, v25

    move-wide/from16 v19, v29

    move-object/from16 v21, v27

    move-object/from16 v22, v31

    move-object/from16 v24, v28

    move-object/from16 v25, v32

    move-object/from16 v27, v34

    move/from16 v28, v35

    invoke-direct/range {v3 .. v28}, Lcom/sec/internal/ims/im/ChatData;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ChatData$State;Ljava/lang/String;ZILcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;ZJLjava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Date;Ljava/lang/String;Z)V

    .line 1373
    return-object v33
.end method

.method private static makeSessionRow(Lcom/sec/internal/ims/im/ChatData;)Landroid/content/ContentValues;
    .locals 9
    .param p0, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 1082
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1084
    .local v0, "cv":Landroid/content/ContentValues;
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "chat_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1085
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getOwnPhoneNum()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "own_sim_imsi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1086
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "sim_imsi"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1087
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getOwnGroupAlias()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "own_group_alias"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1088
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->isGroupChat()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_group_chat"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1089
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "chat_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1090
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData$State;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string/jumbo v2, "status"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1091
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    const-string/jumbo v2, "subject_timestamp"

    const-string/jumbo v3, "subject_participant"

    const-string/jumbo v4, "subject"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    if-eqz v1, :cond_2

    .line 1092
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSubjectData;->getSubject()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1093
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSubjectData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1094
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSubjectData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v7

    .line 1093
    :goto_0
    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1095
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSubjectData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1096
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubjectData()Lcom/sec/internal/ims/im/ImSubjectData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSubjectData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    goto :goto_1

    :cond_1
    move-wide v3, v5

    .line 1095
    :goto_1
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    goto :goto_2

    .line 1098
    :cond_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSubject()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    move-object v1, v7

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1100
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1103
    :goto_2
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    const-string v2, "icon_uri"

    const-string v3, "icon_timestamp"

    const-string v4, "icon_participant"

    const-string v8, "icon_path"

    if-eqz v1, :cond_5

    .line 1104
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1105
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1106
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    move-object v1, v7

    .line 1105
    :goto_3
    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1107
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1108
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getTimestamp()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    goto :goto_4

    :cond_4
    nop

    .line 1107
    :goto_4
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1109
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImIconData;->getIconUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 1111
    :cond_5
    move-object v1, v7

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v8, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1112
    invoke-virtual {v0, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 1114
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1116
    :goto_5
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->isMuted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "is_muted"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1117
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getMaxParticipantsCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "max_participants_count"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1118
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "direction"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1119
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "conversation_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1120
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "contribution_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1121
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1122
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getSessionUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_6
    move-object v1, v7

    .line 1121
    :goto_6
    const-string/jumbo v2, "session_uri"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1123
    nop

    .line 1124
    nop

    .line 1123
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_MANY_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne v1, v2, :cond_7

    .line 1124
    const/4 v1, 0x1

    goto :goto_7

    :cond_7
    const/4 v1, 0x0

    .line 1123
    :goto_7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_broadcast_msg"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1125
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->isReusable()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_reusable"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1126
    nop

    .line 1127
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getPreferredUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 1128
    nop

    .line 1127
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->getPreferredUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1128
    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_8
    nop

    .line 1126
    :goto_8
    const-string/jumbo v1, "preferred_uri"

    invoke-virtual {v0, v1, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1129
    invoke-virtual {p0}, Lcom/sec/internal/ims/im/ChatData;->isChatbotRole()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "is_chatbot_role"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1130
    return-object v0
.end method

.method private matchPreferredUri(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p1, "prefUri"    # Lcom/sec/ims/util/ImsUri;
    .param p2, "sessionPrefUri"    # Lcom/sec/ims/util/ImsUri;

    .line 1353
    if-eqz p1, :cond_0

    sget-object v0, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {p1, v0}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    if-nez p1, :cond_2

    if-nez p2, :cond_2

    :cond_1
    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private onMessageNotificationUpdated(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 7
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1651
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getNotificationParticipant()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 1652
    .local v0, "participant":Lcom/sec/ims/util/ImsUri;
    if-nez v0, :cond_0

    .line 1653
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v2, "onMessageNotificationUpdated participant is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1654
    return-void

    .line 1656
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onMessageNotificationUpdated participant : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1659
    const-wide/16 v1, 0x0

    .line 1661
    .local v1, "timeStamp":J
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v3, v4, :cond_2

    .line 1662
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_SMS:Lcom/sec/internal/ims/im/NotificationStatus;

    if-eq v3, v4, :cond_2

    .line 1663
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->INTERWORKING_MMS:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v3, v4, :cond_1

    goto :goto_0

    .line 1665
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v3, v4, :cond_3

    .line 1666
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastDisplayedTimestamp()Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_1

    .line 1664
    :cond_2
    :goto_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDeliveredTimestamp()J

    move-result-wide v1

    .line 1668
    :cond_3
    :goto_1
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onMessageNotificationUpdated status : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1669
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", timeStamp : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1668
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1671
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getLastNotificationType()Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v3

    .line 1673
    .local v3, "status":I
    invoke-direct {p0, v1, v2, v3}, Lcom/sec/internal/ims/im/ImPersister;->makeMessageNotificationUpdateRow(JI)Landroid/content/ContentValues;

    move-result-object v4

    .line 1674
    .local v4, "cv":Landroid/content/ContentValues;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "imdn_id = \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\' AND "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v6, "sender_uri"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = \'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1677
    .local v5, "where":Ljava/lang/String;
    const-string v6, "notification"

    invoke-direct {p0, v6, v4, v5}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 1678
    return-void
.end method

.method private onMessageUpdated(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 3
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1635
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMessageUpdated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1636
    const/4 v0, 0x0

    .line 1637
    .local v0, "cv":Landroid/content/ContentValues;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_id = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1638
    .local v1, "where":Ljava/lang/String;
    instance-of v2, p1, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v2, :cond_0

    .line 1639
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/ImMessage;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImPersister;->makeImMessageRow(Lcom/sec/internal/ims/im/ImMessage;)Landroid/content/ContentValues;

    move-result-object v0

    goto :goto_0

    .line 1640
    :cond_0
    instance-of v2, p1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_1

    .line 1641
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImPersister;->makeFtMessageRow(Lcom/sec/internal/ims/im/FtMessage;)Landroid/content/ContentValues;

    move-result-object v0

    .line 1643
    :cond_1
    :goto_0
    if-nez v0, :cond_2

    .line 1644
    return-void

    .line 1647
    :cond_2
    const-string v2, "message"

    invoke-direct {p0, v2, v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 1648
    return-void
.end method

.method private onParticipantUpdated(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 1
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1459
    .local v0, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1460
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->onParticipantUpdated(Ljava/util/Collection;)V

    .line 1461
    return-void
.end method

.method private onParticipantUpdated(Ljava/util/Collection;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1464
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1465
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1466
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    new-instance v3, Landroid/util/Pair;

    .line 1467
    invoke-static {v2}, Lcom/sec/internal/ims/im/ImPersister;->makeParticipantRow(Lcom/sec/internal/ims/im/ImParticipant;)Landroid/content/ContentValues;

    move-result-object v4

    new-instance v5, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "_id = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1466
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1468
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1469
    :cond_0
    const-string/jumbo v1, "participant"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Ljava/util/List;)V

    .line 1470
    return-void
.end method

.method private query(Ljava/lang/String;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 14
    .param p1, "inTable"    # Ljava/lang/String;
    .param p2, "inWhere"    # Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .param p3, "projection"    # [Ljava/lang/String;
    .param p4, "groupBy"    # Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 825
    move-object v1, p0

    const/4 v2, 0x0

    .line 826
    .local v2, "cursor":Landroid/database/Cursor;
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    move-object v11, v0

    .line 827
    .local v11, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    move-object v12, p1

    invoke-virtual {v11, p1}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 831
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    move-object v13, v0

    .line 835
    .local v13, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 836
    invoke-virtual {v13}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 838
    if-eqz p2, :cond_0

    .line 839
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereClause()Ljava/lang/String;

    move-result-object v6

    .line 840
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereArgs()[Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    .line 839
    move-object v3, v11

    move-object v4, v13

    move-object/from16 v5, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    move-object v2, v0

    .end local v2    # "cursor":Landroid/database/Cursor;
    .local v0, "cursor":Landroid/database/Cursor;
    goto :goto_0

    .line 842
    .end local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :cond_0
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v3, v11

    move-object v4, v13

    move-object/from16 v5, p3

    move-object/from16 v8, p4

    move-object/from16 v10, p5

    invoke-virtual/range {v3 .. v10}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .end local v2    # "cursor":Landroid/database/Cursor;
    .restart local v0    # "cursor":Landroid/database/Cursor;
    move-object v2, v0

    .line 844
    .end local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :goto_0
    invoke-direct {p0, v13}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 848
    nop

    :goto_1
    invoke-direct {p0, v13}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 849
    goto :goto_2

    .line 848
    :catchall_0
    move-exception v0

    goto :goto_3

    .line 845
    :catch_0
    move-exception v0

    .line 846
    .local v0, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while querying "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 848
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_1

    .line 851
    :goto_2
    return-object v2

    .line 848
    :goto_3
    invoke-direct {p0, v13}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 832
    .end local v13    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v0

    .line 833
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQLiteDiskIOException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    const/4 v3, 0x0

    return-object v3
.end method

.method private query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "inTable"    # Ljava/lang/String;
    .param p2, "inWhere"    # Ljava/lang/String;
    .param p3, "projection"    # [Ljava/lang/String;
    .param p4, "groupBy"    # Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 856
    new-instance v2, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    invoke-direct {v2, p2}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;)V

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method private queryImImdnRecRoutes(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .param p1, "inWhere"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;"
        }
    .end annotation

    .line 1001
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1003
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    const-string v2, "imdnrecroute"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1005
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1006
    nop

    .line 1012
    if-eqz v1, :cond_0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1006
    :cond_0
    return-object v0

    .line 1009
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1010
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->makeImdnRecRoute(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImImdnRecRoute;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1012
    :cond_2
    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1013
    .end local v1    # "cursor":Landroid/database/Cursor;
    return-object v0

    .line 1003
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "inWhere":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1012
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "inWhere":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method private queryMessageIds(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .param p1, "inWhere"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1995
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1997
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const-string v1, "_id"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    .line 2001
    .local v5, "projection":[Ljava/lang/String;
    const-string v3, "message"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 2003
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 2004
    nop

    .line 2009
    if-eqz v2, :cond_0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2004
    :cond_0
    return-object v0

    .line 2006
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2007
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2009
    :cond_2
    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2011
    .end local v2    # "cursor":Landroid/database/Cursor;
    return-object v0

    .line 2001
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "inWhere":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2009
    .restart local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "inWhere":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method private queryMessages(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .param p1, "inWhere"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 930
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 932
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    const-string v2, "message"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 934
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 935
    nop

    .line 947
    if-eqz v1, :cond_0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 935
    :cond_0
    return-object v0

    .line 938
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 939
    const-string v3, "is_filetransfer"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    move v3, v4

    .line 941
    .local v3, "isFileTransfer":Z
    if-eqz v3, :cond_3

    .line 942
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->makeFtMessage(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 944
    :cond_3
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->makeImMessage(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 946
    .end local v3    # "isFileTransfer":Z
    :goto_2
    goto :goto_0

    .line 947
    :cond_4
    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 948
    .end local v1    # "cursor":Landroid/database/Cursor;
    return-object v0

    .line 932
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "inWhere":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 947
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "inWhere":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method private queryMessagesForTapi(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "table"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 752
    const/4 v0, 0x0

    .line 753
    .local v0, "cursor":Landroid/database/Cursor;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 754
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 756
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v9, p5

    :try_start_0
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 758
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 762
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 763
    goto :goto_1

    .line 762
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 759
    :catch_0
    move-exception v2

    .line 760
    .local v2, "e":Landroid/database/SQLException;
    :try_start_1
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while queryMessagesForTapi. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 762
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 764
    :goto_1
    return-object v0

    .line 762
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2
.end method

.method private queryParticipants(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .param p1, "inWhere"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;"
        }
    .end annotation

    .line 979
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 981
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    const-string/jumbo v2, "participant"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 984
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 985
    nop

    .line 990
    if-eqz v1, :cond_0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 985
    :cond_0
    return-object v0

    .line 987
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 988
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->makeParticipant(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 990
    :cond_2
    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 991
    .end local v1    # "cursor":Landroid/database/Cursor;
    return-object v0

    .line 981
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "inWhere":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 990
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "inWhere":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method private setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 1474
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1477
    goto :goto_0

    .line 1475
    :catch_0
    move-exception v0

    .line 1476
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLException while setTransactionSuccessful:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1478
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    return-void
.end method

.method private update(Ljava/lang/String;Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;)V
    .locals 2
    .param p1, "table"    # Ljava/lang/String;
    .param p2, "cv"    # Landroid/content/ContentValues;
    .param p3, "where"    # Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    .line 889
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 890
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;>;"
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 891
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Ljava/util/List;)V

    .line 892
    return-void
.end method

.method private update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V
    .locals 3
    .param p1, "table"    # Ljava/lang/String;
    .param p2, "cv"    # Landroid/content/ContentValues;
    .param p3, "where"    # Ljava/lang/String;

    .line 895
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 896
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;>;"
    new-instance v1, Landroid/util/Pair;

    new-instance v2, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    invoke-direct {v2, p3}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, p2, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 897
    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Ljava/util/List;)V

    .line 898
    return-void
.end method

.method private update(Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .param p1, "table"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Landroid/content/ContentValues;",
            "Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;",
            ">;>;)V"
        }
    .end annotation

    .line 863
    .local p2, "contentValueAndWhereList":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;>;"
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 867
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 868
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 870
    :try_start_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 871
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;"
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v3, :cond_0

    .line 872
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/content/ContentValues;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereClause()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereArgs()[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, p1, v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_1

    .line 874
    :cond_0
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Landroid/content/ContentValues;

    const/4 v4, 0x0

    invoke-virtual {v0, p1, v3, v4, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 876
    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;>;"
    :goto_1
    goto :goto_0

    .line 877
    :cond_1
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 884
    :goto_2
    nop

    :goto_3
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 885
    goto :goto_4

    .line 884
    :catchall_0
    move-exception v1

    goto :goto_5

    .line 881
    :catch_0
    move-exception v1

    .line 882
    .local v1, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQL exception while update. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    nop

    .end local v1    # "e":Landroid/database/SQLException;
    goto :goto_3

    .line 878
    :catch_1
    move-exception v1

    .line 879
    .local v1, "e":Landroid/database/sqlite/SQLiteFullException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteOutOfMemoryException while update. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 880
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImPersister;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImModule;->notifyDeviceOutOfMemory()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v1    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_2

    .line 886
    :goto_4
    return-void

    .line 884
    :goto_5
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v1

    .line 864
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_2
    move-exception v0

    .line 865
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    return-void
.end method


# virtual methods
.method closeDB()V
    .locals 3

    .line 2665
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "closeDB()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2666
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->close()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2670
    goto :goto_0

    .line 2667
    :catch_0
    move-exception v0

    .line 2668
    .local v0, "e":Ljava/lang/IllegalStateException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Closing mDatabaseHelper was failed"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2669
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .line 2671
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :goto_0
    return-void
.end method

.method public cloudDeleteParticipant(Ljava/lang/String;)I
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 2379
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2380
    .local v0, "where":Ljava/lang/String;
    const-string/jumbo v1, "participant"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 2381
    const/4 v1, 0x0

    return v1
.end method

.method public cloudInsertMessage(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2246
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cloudInsertMessage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2250
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2254
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2256
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2259
    :try_start_1
    const-string v2, "message"

    invoke-virtual {v1, v2, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 2260
    .local v2, "rowId":J
    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 2261
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cloudInsertMessage: rowId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2262
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_0

    .line 2264
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v4, "cloudInsertMessage: SQL exception while inserting a message."

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2267
    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2268
    nop

    .line 2269
    invoke-static {p1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 2267
    .end local v2    # "rowId":J
    :catchall_0
    move-exception v0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2251
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v1

    .line 2252
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2253
    return-object v0
.end method

.method public cloudInsertNotification(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2413
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2417
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2419
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2422
    :try_start_1
    const-string v2, "notification"

    invoke-virtual {v1, v2, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 2423
    .local v2, "rowId":J
    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 2424
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_0

    .line 2426
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v4, "cloudInsertNotification: SQL exception while inserting a notification."

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2430
    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2431
    nop

    .line 2432
    invoke-static {p1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 2430
    .end local v2    # "rowId":J
    :catchall_0
    move-exception v0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2414
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v1

    .line 2415
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2416
    return-object v0
.end method

.method public cloudInsertParticipant()Landroid/net/Uri;
    .locals 1

    .line 2349
    const/4 v0, 0x0

    return-object v0
.end method

.method public cloudInsertParticipant(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 6
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2355
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2359
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2361
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2364
    :try_start_1
    const-string/jumbo v2, "participant"

    invoke-virtual {v1, v2, v0, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 2365
    .local v2, "rowId":J
    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    .line 2366
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cloudInsertParticipant: rowId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2367
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_0

    .line 2369
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v4, "cloudInsertParticipant: SQL exception while inserting a participant."

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2373
    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2374
    nop

    .line 2375
    invoke-static {p1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 2373
    .end local v2    # "rowId":J
    :catchall_0
    move-exception v0

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2356
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v1

    .line 2357
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2358
    return-object v0
.end method

.method public cloudUpdateMessage(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "msgId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2273
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateCloudMessage"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2277
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2281
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2282
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2283
    const/4 v1, 0x0

    .line 2285
    .local v1, "row":I
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "_id = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2286
    .local v2, "where":Ljava/lang/String;
    const-string v3, "message"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, p2, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    move v1, v3

    .line 2287
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2291
    .end local v2    # "where":Ljava/lang/String;
    nop

    :goto_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2292
    goto :goto_1

    .line 2291
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 2288
    :catch_0
    move-exception v2

    .line 2289
    .local v2, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while updating a message. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2291
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 2293
    :goto_1
    return v1

    .line 2291
    :goto_2
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 2278
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "row":I
    :catch_1
    move-exception v0

    .line 2279
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2280
    const/4 v1, 0x0

    return v1
.end method

.method public cloudUpdateNotification(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2436
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cloudUpdateNotification imdnId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2440
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2444
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2445
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2446
    const/4 v2, 0x0

    .line 2448
    .local v2, "row":I
    :try_start_1
    const-string v3, "imdn_id=?"

    .line 2449
    .local v3, "where":Ljava/lang/String;
    const-string v4, "notification"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    aput-object p1, v5, v0

    invoke-virtual {v1, v4, p2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    move v2, v0

    .line 2450
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2454
    .end local v3    # "where":Ljava/lang/String;
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2455
    goto :goto_1

    .line 2454
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 2451
    :catch_0
    move-exception v0

    .line 2452
    .local v0, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while updating a message. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2454
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 2456
    :goto_1
    return v2

    .line 2454
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2441
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v2    # "row":I
    :catch_1
    move-exception v1

    .line 2442
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2443
    return v0
.end method

.method public cloudUpdateParticipant(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2386
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cloudUpdateParticipant"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2390
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2394
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2395
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2396
    const/4 v2, 0x0

    .line 2398
    .local v2, "row":I
    :try_start_1
    const-string v3, "_id=?"

    .line 2399
    .local v3, "where":Ljava/lang/String;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v0

    move-object v0, v4

    .line 2400
    .local v0, "whereArgs":[Ljava/lang/String;
    const-string/jumbo v4, "participant"

    invoke-virtual {v1, v4, p2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    move v2, v4

    .line 2401
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2405
    .end local v0    # "whereArgs":[Ljava/lang/String;
    .end local v3    # "where":Ljava/lang/String;
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2406
    goto :goto_1

    .line 2405
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 2402
    :catch_0
    move-exception v0

    .line 2403
    .local v0, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while updating a message. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2405
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 2407
    :goto_1
    return v2

    .line 2405
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2391
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v2    # "row":I
    :catch_1
    move-exception v1

    .line 2392
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2393
    return v0
.end method

.method public cloudUpdateSession(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 6
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 2297
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateCloudSession"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2301
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2305
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2306
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2307
    const/4 v2, 0x0

    .line 2309
    .local v2, "row":I
    :try_start_1
    const-string v3, "chat_id=?"

    .line 2310
    .local v3, "where":Ljava/lang/String;
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    aput-object p1, v4, v0

    move-object v0, v4

    .line 2311
    .local v0, "whereArgs":[Ljava/lang/String;
    const-string/jumbo v4, "session"

    invoke-virtual {v1, v4, p2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    move v2, v4

    .line 2312
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2316
    .end local v0    # "whereArgs":[Ljava/lang/String;
    .end local v3    # "where":Ljava/lang/String;
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2317
    goto :goto_1

    .line 2316
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 2313
    :catch_0
    move-exception v0

    .line 2314
    .local v0, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while updating a message. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2316
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 2318
    :goto_1
    return v2

    .line 2316
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2302
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v2    # "row":I
    :catch_1
    move-exception v1

    .line 2303
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2304
    return v0
.end method

.method protected deleteMessage(I)V
    .locals 2
    .param p1, "messageId"    # I

    .line 1681
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessageNotification(I)V

    .line 1682
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteImdnRecRoute(I)V

    .line 1684
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1685
    .local v0, "whereClause":Ljava/lang/String;
    const-string v1, "message"

    invoke-direct {p0, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1686
    return-void
.end method

.method protected deleteMessage(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;

    .line 1689
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryAllMessageIdsByChatId(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    .line 1690
    .local v0, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessageNotification(Ljava/util/List;)V

    .line 1691
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->deleteImdnRecRoute(Ljava/util/List;)V

    .line 1693
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chat_id = \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1694
    .local v1, "whereClause":Ljava/lang/String;
    const-string v2, "message"

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1695
    return-void
.end method

.method protected deleteParticipant(Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1449
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1450
    .local v0, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1451
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1452
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1453
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "_id in (\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\', \'"

    invoke-static {v2, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\')"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1454
    .local v1, "where":Ljava/lang/String;
    const-string/jumbo v2, "participant"

    invoke-direct {p0, v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->delete(Ljava/lang/String;Ljava/lang/String;)V

    .line 1455
    return-void
.end method

.method protected insertParticipant(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 1
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 1401
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1402
    .local v0, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1403
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->insertParticipant(Ljava/util/Collection;)V

    .line 1404
    return-void
.end method

.method protected insertSession(Lcom/sec/internal/ims/im/ChatData;)V
    .locals 7
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 1031
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "insertSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1035
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1039
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1040
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImPersister;->makeSessionRow(Lcom/sec/internal/ims/im/ChatData;)Landroid/content/ContentValues;

    move-result-object v1

    .line 1042
    .local v1, "cv":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1044
    :try_start_1
    const-string/jumbo v2, "session"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 1045
    .local v2, "rowId":J
    const-wide/16 v4, -0x1

    cmp-long v4, v2, v4

    if-eqz v4, :cond_0

    .line 1046
    sget-object v4, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Set chat id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1047
    long-to-int v4, v2

    invoke-virtual {p1, v4}, Lcom/sec/internal/ims/im/ChatData;->setId(I)V

    .line 1048
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V

    goto :goto_0

    .line 1050
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string v5, "SQL exception while inserting a session."

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1053
    .end local v2    # "rowId":J
    :goto_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1054
    nop

    .line 1055
    return-void

    .line 1053
    :catchall_0
    move-exception v2

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 1036
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "cv":Landroid/content/ContentValues;
    :catch_0
    move-exception v0

    .line 1037
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    return-void
.end method

.method protected onSessionUpdated(Lcom/sec/internal/ims/im/ChatData;)V
    .locals 8
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 1058
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSessionUpdated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1060
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1061
    .local v0, "where":Ljava/lang/String;
    invoke-static {p1}, Lcom/sec/internal/ims/im/ImPersister;->makeSessionRow(Lcom/sec/internal/ims/im/ChatData;)Landroid/content/ContentValues;

    move-result-object v1

    const-string/jumbo v2, "session"

    invoke-direct {p0, v2, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 1063
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v1

    .line 1064
    .local v1, "chatId":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImPersister;->mResolver:Landroid/content/ContentResolver;

    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    .line 1065
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "content://com.samsung.rcs.im/chat/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 1066
    .local v2, "uri":Landroid/net/Uri;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImPersister;->mResolver:Landroid/content/ContentResolver;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1068
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onSessionUpdated, state: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/im/ChatData$State;->ACTIVE:Lcom/sec/internal/ims/im/ChatData$State;

    if-eq v3, v5, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v3

    sget-object v5, Lcom/sec/internal/ims/im/ChatData$State;->NONE:Lcom/sec/internal/ims/im/ChatData$State;

    if-ne v3, v5, :cond_1

    .line 1070
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "content://com.samsung.rcs.cmstore/chat/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 1071
    .local v3, "storeUri":Landroid/net/Uri;
    sget-object v5, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "onSessionUpdated, storeUri: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", iconPath: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getIconData()Lcom/sec/internal/ims/im/ImIconData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImIconData;->getIconLocation()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImPersister;->mResolver:Landroid/content/ContentResolver;

    invoke-virtual {v5, v3, v4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1075
    .end local v3    # "storeUri":Landroid/net/Uri;
    :cond_1
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onSessionUpdated: notifyChange to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "(state="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1076
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getState()Lcom/sec/internal/ims/im/ChatData$State;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1075
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    .end local v2    # "uri":Landroid/net/Uri;
    :cond_2
    return-void
.end method

.method public queryAllChatIDwithFailedFTMessages()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2108
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryAllChatIDwithFailedFTMessages at bootup"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2111
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(IFNULL(ft_status, 0) == "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") AND IFNULL("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "direction"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", 0) != "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    .line 2112
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2114
    .local v1, "inWhere":Ljava/lang/String;
    const-string v2, "chat_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v6

    .line 2117
    .local v6, "projection":[Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "queryAllChatIDwithFailedFTMessages lsj, inWhere: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2119
    const-string v4, "message"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, v1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2120
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 2121
    nop

    .line 2128
    if-eqz v3, :cond_0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2121
    :cond_0
    return-object v0

    .line 2123
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v7, "queryAllChatIDwithFailedFTMessages: "

    if-eqz v5, :cond_2

    .line 2124
    :try_start_1
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2125
    .local v5, "chatId":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2126
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2127
    nop

    .end local v5    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 2128
    :cond_2
    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2129
    .end local v3    # "cursor":Landroid/database/Cursor;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2131
    return-object v0

    .line 2119
    .restart local v3    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "inWhere":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2128
    .restart local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "inWhere":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :catchall_1
    move-exception v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4
.end method

.method public queryAllChatIDwithPendingMessages()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2079
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "queryAllChatIDwithPendingMessages at bootup"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2080
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2082
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(IFNULL(status, 4) != "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " OR IFNULL("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "ft_status"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", 4) != "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2083
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") AND IFNULL("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "direction"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", 2) != "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    .line 2084
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " AND ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "notification_status"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " < "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 2085
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "state"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") != "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2088
    .local v1, "inWhere":Ljava/lang/String;
    const-string v2, "chat_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v6

    .line 2092
    .local v6, "projection":[Ljava/lang/String;
    const-string v4, "message"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, v1

    invoke-direct/range {v3 .. v8}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 2093
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-nez v3, :cond_1

    .line 2094
    nop

    .line 2101
    if-eqz v3, :cond_0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2094
    :cond_0
    return-object v0

    .line 2096
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string/jumbo v7, "queryAllChatIDwithPendingMessages: "

    if-eqz v5, :cond_2

    .line 2097
    :try_start_1
    invoke-interface {v3, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2098
    .local v5, "chatId":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2099
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2100
    nop

    .end local v5    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 2101
    :cond_2
    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2102
    .end local v3    # "cursor":Landroid/database/Cursor;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2104
    return-object v0

    .line 2092
    .restart local v3    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "inWhere":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2101
    .restart local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "inWhere":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :catchall_1
    move-exception v4

    invoke-static {v2, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4
.end method

.method public queryAllMessageIdsByChatId(Ljava/lang/String;Z)Ljava/util/List;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "isFtOnly"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1926
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1927
    .local v0, "inWhere":Ljava/lang/String;
    if-eqz p2, :cond_0

    .line 1928
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " AND is_filetransfer = \'1\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1930
    :cond_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIds(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public queryAllSessionByParticipant(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Ljava/util/List;
    .locals 13
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1224
    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryAllSessionByParticipant chatType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1226
    const-string/jumbo v0, "session, participant"

    .line 1227
    .local v0, "inTable":Ljava/lang/String;
    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v8, 0x0

    const-string/jumbo v2, "session"

    aput-object v2, v1, v8

    const-string v2, "chat_id"

    const/4 v9, 0x1

    aput-object v2, v1, v9

    const/4 v3, 0x2

    const-string/jumbo v4, "participant"

    aput-object v4, v1, v3

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    const-string v3, "chat_type"

    aput-object v3, v1, v2

    .line 1229
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 1227
    const-string v2, "%s.%s=%s.%s and %s=%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1230
    .local v1, "inWhere":Ljava/lang/String;
    const-string v2, "DISTINCT session.chat_id"

    const-string/jumbo v3, "participant.uri"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v5

    .line 1233
    .local v5, "projection":[Ljava/lang/String;
    const/4 v10, 0x0

    .line 1234
    .local v10, "chatId":Ljava/lang/String;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v11, v2

    .line 1236
    .local v11, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, v0

    move-object v4, v1

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1237
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 1238
    nop

    .line 1248
    if-eqz v2, :cond_0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1238
    :cond_0
    return-object v3

    .line 1240
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1241
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    .line 1242
    .local v4, "participantUri":Lcom/sec/ims/util/ImsUri;
    invoke-interface {p1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1243
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v10, v6

    .line 1244
    sget-object v6, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Chat found:"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1245
    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1247
    .end local v4    # "participantUri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_0

    .line 1248
    :cond_3
    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1250
    .end local v2    # "cursor":Landroid/database/Cursor;
    return-object v11

    .line 1236
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "inTable":Ljava/lang/String;
    .end local v1    # "inWhere":Ljava/lang/String;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v10    # "chatId":Ljava/lang/String;
    .end local v11    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1248
    .restart local v0    # "inTable":Ljava/lang/String;
    .restart local v1    # "inWhere":Ljava/lang/String;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v10    # "chatId":Ljava/lang/String;
    .restart local v11    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .restart local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4
.end method

.method public queryChatMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 769
    const-string v1, "chatmessageview"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/ImPersister;->queryMessagesForTapi(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryChatbotRoleUris()Ljava/util/Collection;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation

    .line 2222
    const-string/jumbo v6, "participant, session"

    .line 2223
    .local v6, "inTable":Ljava/lang/String;
    const-string/jumbo v7, "participant.chat_id = session.chat_id AND session.is_group_chat = 0 AND session.is_chatbot_role = 1"

    .line 2227
    .local v7, "inWhere":Ljava/lang/String;
    const-string/jumbo v8, "uri"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v3

    .line 2231
    .local v3, "projection":[Ljava/lang/String;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    .line 2232
    .local v9, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, v6

    move-object v2, v7

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2234
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2235
    nop

    .line 2240
    if-eqz v0, :cond_0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2235
    :cond_0
    return-object v9

    .line 2237
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2238
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2240
    :cond_2
    invoke-static {v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2241
    .end local v0    # "cursor":Landroid/database/Cursor;
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryChatbotRoleUris: size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v9}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2242
    return-object v9

    .line 2232
    .restart local v0    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v3    # "projection":[Ljava/lang/String;
    .end local v6    # "inTable":Ljava/lang/String;
    .end local v7    # "inWhere":Ljava/lang/String;
    .end local v9    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2240
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v3    # "projection":[Ljava/lang/String;
    .restart local v6    # "inTable":Ljava/lang/String;
    .restart local v7    # "inWhere":Ljava/lang/String;
    .restart local v9    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2
.end method

.method public queryFtMessageByFileTransferId(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;
    .locals 3
    .param p1, "ftId"    # Ljava/lang/String;
    .param p2, "chatId"    # Ljava/lang/String;

    .line 1915
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "is_filetransfer = \'1\' AND file_transfer_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1918
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1919
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1920
    const/4 v2, 0x0

    return-object v2

    .line 1922
    :cond_0
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    return-object v2
.end method

.method public queryFtMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 774
    const-string v1, "filetransferview"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/im/ImPersister;->queryMessagesForTapi(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method queryImImdnRecRoute(Lcom/sec/internal/ims/im/MessageBase;)Ljava/util/List;
    .locals 2
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ImImdnRecRoute;",
            ">;"
        }
    .end annotation

    .line 1549
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v0

    if-lez v0, :cond_0

    .line 1550
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1551
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "message_id = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " OR ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "imdn_id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1552
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "message_id"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = 0)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1554
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryImImdnRecRoutes(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 1556
    .end local v0    # "inWhere":Ljava/lang/String;
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public queryLastSentMessages(Ljava/util/List;)Ljava/util/List;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    .line 2154
    .local p1, "listRequestMessageId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "chat_id"

    const-string/jumbo v3, "request_message_id"

    sget-object v4, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "queryLastSentMessages listRequestMessageId size = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2155
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2154
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2156
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2159
    .local v4, "ret":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    :try_start_0
    iget-object v5, v1, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2163
    .local v5, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 2164
    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 2166
    :try_start_1
    new-instance v6, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v6}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    move-object v15, v6

    .line 2167
    .local v15, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v6, "message"

    invoke-virtual {v15, v6}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 2168
    const/4 v6, 0x0

    .line 2169
    .local v6, "orderBy":Ljava/lang/String;
    const/4 v7, 0x0

    .line 2170
    .local v7, "limit":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "list of request message ids"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2171
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v8

    const/4 v14, 0x1

    if-lt v8, v14, :cond_0

    .line 2172
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "request_message_id IN ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", "

    .line 2173
    invoke-static {v9, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2172
    invoke-virtual {v15, v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    move-object/from16 v16, v6

    move-object/from16 v17, v7

    goto :goto_0

    .line 2175
    :cond_0
    const-string/jumbo v8, "sent_timestamp DESC"

    move-object v6, v8

    .line 2176
    const-string v8, "1"

    move-object v7, v8

    move-object/from16 v16, v6

    move-object/from16 v17, v7

    .line 2178
    .end local v6    # "orderBy":Ljava/lang/String;
    .end local v7    # "limit":Ljava/lang/String;
    .local v16, "orderBy":Ljava/lang/String;
    .local v17, "limit":Ljava/lang/String;
    :goto_0
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v6, v15

    move-object v7, v5

    move-object/from16 v13, v16

    move v2, v14

    move-object/from16 v14, v17

    invoke-virtual/range {v6 .. v14}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .local v6, "cursor":Landroid/database/Cursor;
    const/4 v7, 0x0

    .line 2180
    :goto_1
    :try_start_2
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 2181
    nop

    .line 2182
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 2181
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 2183
    .local v8, "requestMessageID":I
    nop

    .line 2184
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 2183
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 2185
    .local v9, "chatID":Ljava/lang/String;
    const-string v10, "is_filetransfer"

    .line 2186
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 2185
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 2188
    .local v10, "isFileTransfer":I
    const/4 v11, 0x0

    .line 2189
    .local v11, "resumeable":I
    if-nez v10, :cond_1

    .line 2190
    :try_start_3
    const-string/jumbo v12, "status"

    invoke-interface {v6, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v6, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .local v12, "status":I
    goto :goto_2

    .line 2178
    .end local v8    # "requestMessageID":I
    .end local v9    # "chatID":Ljava/lang/String;
    .end local v10    # "isFileTransfer":I
    .end local v11    # "resumeable":I
    .end local v12    # "status":I
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v18, v15

    goto :goto_4

    .line 2192
    .restart local v8    # "requestMessageID":I
    .restart local v9    # "chatID":Ljava/lang/String;
    .restart local v10    # "isFileTransfer":I
    .restart local v11    # "resumeable":I
    :cond_1
    :try_start_4
    const-string v12, "ft_status"

    invoke-interface {v6, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v6, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 2193
    .restart local v12    # "status":I
    const-string v13, "is_resumable"

    .line 2194
    invoke-interface {v6, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    .line 2193
    invoke-interface {v6, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    move v11, v13

    .line 2197
    :goto_2
    new-instance v13, Landroid/os/Bundle;

    invoke-direct {v13}, Landroid/os/Bundle;-><init>()V

    .line 2198
    .local v13, "bundle":Landroid/os/Bundle;
    invoke-virtual {v13, v0, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2199
    move-object/from16 v18, v15

    .end local v15    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .local v18, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    int-to-long v14, v8

    :try_start_5
    invoke-virtual {v13, v3, v14, v15}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 2200
    const-string v14, "is_file_transfer"

    invoke-virtual {v13, v14, v10}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2201
    sget-object v14, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-string/jumbo v15, "response_status"

    if-ne v12, v14, :cond_2

    .line 2202
    const/4 v14, 0x0

    :try_start_6
    invoke-virtual {v13, v15, v14}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_3

    .line 2203
    :cond_2
    sget-object v14, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v14

    if-ne v12, v14, :cond_3

    .line 2204
    invoke-virtual {v13, v15, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 2206
    :cond_3
    :goto_3
    const-string/jumbo v14, "resumable_option_code"

    invoke-virtual {v13, v14, v11}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2207
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 2208
    move-object/from16 v15, v18

    .end local v8    # "requestMessageID":I
    .end local v9    # "chatID":Ljava/lang/String;
    .end local v10    # "isFileTransfer":I
    .end local v11    # "resumeable":I
    .end local v12    # "status":I
    .end local v13    # "bundle":Landroid/os/Bundle;
    goto/16 :goto_1

    .line 2178
    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_4

    .line 2209
    .end local v18    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v15    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :cond_4
    move-object/from16 v18, v15

    .end local v15    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v18    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    :try_start_7
    invoke-static {v7, v6}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2210
    .end local v6    # "cursor":Landroid/database/Cursor;
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_7
    .catch Landroid/database/SQLException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 2216
    .end local v16    # "orderBy":Ljava/lang/String;
    .end local v17    # "limit":Ljava/lang/String;
    .end local v18    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    goto :goto_5

    .line 2178
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local v15    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v16    # "orderBy":Ljava/lang/String;
    .restart local v17    # "limit":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v18, v15

    move-object v2, v0

    .end local v4    # "ret":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .end local v5    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local v15    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .end local v16    # "orderBy":Ljava/lang/String;
    .end local v17    # "limit":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "listRequestMessageId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_4
    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 2209
    .restart local v4    # "ret":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .restart local v5    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v6    # "cursor":Landroid/database/Cursor;
    .restart local v16    # "orderBy":Ljava/lang/String;
    .restart local v17    # "limit":Ljava/lang/String;
    .restart local v18    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "listRequestMessageId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_3
    move-exception v0

    move-object v3, v0

    if-eqz v6, :cond_5

    :try_start_9
    invoke-static {v2, v6}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v4    # "ret":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .end local v5    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "listRequestMessageId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5
    throw v3
    :try_end_9
    .catch Landroid/database/SQLException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 2216
    .end local v6    # "cursor":Landroid/database/Cursor;
    .end local v16    # "orderBy":Ljava/lang/String;
    .end local v17    # "limit":Ljava/lang/String;
    .end local v18    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v4    # "ret":Ljava/util/List;, "Ljava/util/List<Landroid/os/Bundle;>;"
    .restart local v5    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "listRequestMessageId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_4
    move-exception v0

    goto :goto_6

    .line 2211
    :catch_0
    move-exception v0

    .line 2212
    .local v0, "e":Landroid/database/SQLException;
    :try_start_a
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while queryAllChatIDwithPendingMessages. "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 2216
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    :goto_5
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 2217
    nop

    .line 2218
    return-object v4

    .line 2216
    :goto_6
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 2160
    .end local v5    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v0

    .line 2161
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQLiteDiskIOException : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2162
    return-object v4
.end method

.method public queryMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 2
    .param p1, "msgId"    # Ljava/lang/String;

    .line 1023
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1024
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1025
    const/4 v1, 0x0

    return-object v1

    .line 1027
    :cond_0
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    return-object v1
.end method

.method public queryMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 3
    .param p1, "imdn"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 1905
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "imdn_message_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "direction"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1906
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1907
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1908
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1909
    const/4 v2, 0x0

    return-object v2

    .line 1911
    :cond_0
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    return-object v2
.end method

.method public queryMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 4
    .param p1, "imdn"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "chatId"    # Ljava/lang/String;
    .param p4, "ownImsi"    # Ljava/lang/String;

    .line 1885
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "imdn_message_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "direction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " = \'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1886
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "chat_id"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "sim_imsi"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " IN (\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', \'\')"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1889
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1890
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1891
    const/4 v2, 0x0

    return-object v2

    .line 1893
    :cond_0
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    return-object v2
.end method

.method public queryMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "timestamp"    # Ljava/lang/Long;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            "Ljava/lang/Long;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2066
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryMessageIdsForDisplayAggregation: chatId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", direction = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", timestamp = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2068
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "notification_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 2070
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " AND "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "notification_disposition_mask"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " & "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 2072
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " != 0 AND "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "delivered_timestamp"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " <= "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "direction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2074
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2075
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIds(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public queryMessageIdsForPendingNotification(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2053
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryMessagesForPendingNotification:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2054
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND (IFNULL("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", 4) != "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2055
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " OR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "is_filetransfer"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = 1) AND IFNULL("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "direction"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", 2) = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    .line 2057
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "notification_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " < "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "disposition_notification_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2061
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIds(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public queryMessageNotification([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 802
    const/4 v0, 0x0

    .line 805
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 809
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 810
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 812
    :try_start_1
    const-string v3, "notification"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 814
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 818
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 819
    goto :goto_1

    .line 818
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 815
    :catch_0
    move-exception v2

    .line 816
    .local v2, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while querying all sessions. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 818
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 820
    :goto_1
    return-object v0

    .line 818
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 806
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v1

    .line 807
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 808
    const/4 v2, 0x0

    return-object v2
.end method

.method public queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 729
    const/4 v0, 0x0

    .line 732
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 736
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 737
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 739
    :try_start_1
    const-string v3, "message"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 741
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 745
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 746
    goto :goto_1

    .line 745
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 742
    :catch_0
    move-exception v2

    .line 743
    .local v2, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while querying all sessions. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 745
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 747
    :goto_1
    return-object v0

    .line 745
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 733
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v1

    .line 734
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    const/4 v2, 0x0

    return-object v2
.end method

.method public queryMessages(Ljava/util/Collection;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 1869
    .local p1, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id in ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1871
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public queryMessagesByChatIdForDump(Ljava/lang/String;I)Ljava/util/List;
    .locals 25
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "maxCount"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1934
    move-object/from16 v1, p0

    const-string v0, "message_type"

    new-instance v2, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v2}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 1935
    .local v2, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v3, "message"

    invoke-virtual {v2, v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1936
    new-instance v3, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "chat_id = \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v12, p1

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;)V

    move-object v13, v3

    .line 1938
    .local v13, "inWhere":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    const-string v14, "imdn_message_id"

    const-string v15, "message_type"

    const-string v16, "body"

    const-string v17, "file_name"

    const-string/jumbo v18, "status"

    const-string v19, "bytes_transf"

    const-string v20, "file_size"

    const-string v21, "direction"

    const-string/jumbo v22, "sent_timestamp"

    const-string v23, "delivered_timestamp"

    const-string v24, "notification_status"

    filled-new-array/range {v14 .. v24}, [Ljava/lang/String;

    move-result-object v5

    .line 1944
    .local v5, "projection":[Ljava/lang/String;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move-object v14, v3

    .line 1947
    .local v14, "logs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :try_start_0
    iget-object v3, v1, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v11, v3

    .line 1951
    .local v11, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 1952
    invoke-virtual {v11}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 1953
    :try_start_1
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereClause()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;->getWhereArgs()[Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string/jumbo v10, "sent_timestamp DESC"

    .line 1954
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v16
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1953
    move-object v3, v2

    move-object v4, v11

    move-object v15, v11

    .end local v11    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .local v15, "db":Landroid/database/sqlite/SQLiteDatabase;
    move-object/from16 v11, v16

    :try_start_2
    invoke-virtual/range {v3 .. v11}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 1955
    .local v3, "cursor":Landroid/database/Cursor;
    if-eqz v3, :cond_3

    .line 1956
    :goto_0
    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1958
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-nez v4, :cond_0

    .line 1960
    const-string v4, "FtMessage ["

    .local v4, "str":Ljava/lang/String;
    goto :goto_1

    .line 1961
    .end local v4    # "str":Ljava/lang/String;
    :cond_0
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_1

    .line 1963
    const-string v4, "ImMessage ["

    .restart local v4    # "str":Ljava/lang/String;
    goto :goto_1

    .line 1965
    .end local v4    # "str":Ljava/lang/String;
    :cond_1
    const-string v4, "  Message ["

    .line 1967
    .restart local v4    # "str":Ljava/lang/String;
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "imdnId="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "imdn_message_id"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", type="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1968
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", status="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "status"

    .line 1969
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", direction="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "direction"

    .line 1970
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", sentTime="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v7, "sent_timestamp"

    .line 1971
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", deliveredTime="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "delivered_timestamp"

    .line 1972
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", NotificationStatus="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "notification_status"

    .line 1973
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    .line 1974
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    if-nez v6, :cond_2

    .line 1976
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", filename="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "file_name"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", transferredByte="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "bytes_transf"

    .line 1977
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", fileSize="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "file_size"

    .line 1978
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    goto :goto_2

    .line 1980
    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", body="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "body"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v4, v6

    .line 1982
    :goto_2
    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1983
    nop

    .end local v4    # "str":Ljava/lang/String;
    goto/16 :goto_0

    .line 1953
    :catchall_0
    move-exception v0

    move-object v4, v0

    goto :goto_4

    .line 1985
    :cond_3
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1986
    if-eqz v3, :cond_4

    const/4 v4, 0x0

    :try_start_4
    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1989
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_4
    nop

    :goto_3
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 1990
    goto :goto_6

    .line 1953
    .end local v2    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v13    # "inWhere":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .end local v14    # "logs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "chatId":Ljava/lang/String;
    .end local p2    # "maxCount":I
    :goto_4
    :try_start_5
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1986
    .restart local v2    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v13    # "inWhere":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .restart local v14    # "logs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "chatId":Ljava/lang/String;
    .restart local p2    # "maxCount":I
    :catchall_1
    move-exception v0

    move-object v6, v0

    if-eqz v3, :cond_5

    :try_start_6
    invoke-static {v4, v3}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v2    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v13    # "inWhere":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .end local v14    # "logs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "chatId":Ljava/lang/String;
    .end local p2    # "maxCount":I
    :cond_5
    throw v6
    :try_end_6
    .catch Landroid/database/SQLException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .end local v3    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v13    # "inWhere":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .restart local v14    # "logs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "chatId":Ljava/lang/String;
    .restart local p2    # "maxCount":I
    :catch_0
    move-exception v0

    goto :goto_5

    .line 1989
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v11    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_2
    move-exception v0

    move-object v15, v11

    .end local v11    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    goto :goto_7

    .line 1986
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v11    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v0

    move-object v15, v11

    .line 1987
    .end local v11    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .local v0, "e":Landroid/database/SQLException;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_5
    :try_start_7
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while querying "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 1989
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_3

    .line 1991
    :goto_6
    return-object v14

    .line 1989
    :catchall_3
    move-exception v0

    :goto_7
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 1948
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_2
    move-exception v0

    .line 1949
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQLiteDiskIOException : "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1950
    const/4 v3, 0x0

    return-object v3
.end method

.method public queryMessagesIdsForRevoke(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2033
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryImMessagesIdsForRevoke:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "revocation_status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->AVAILABLE:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 2037
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->PENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->SENDING:Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;

    .line 2038
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase$RevocationStatus;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "))"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2040
    .local v0, "inWhere":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2041
    .local v1, "needToRevokeMessages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    const-string v3, "message"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 2042
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 2043
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2044
    const-string v3, "_id"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2041
    :catchall_0
    move-exception v3

    .end local v0    # "inWhere":Ljava/lang/String;
    .end local v1    # "needToRevokeMessages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "chatId":Ljava/lang/String;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2047
    .restart local v0    # "inWhere":Ljava/lang/String;
    .restart local v1    # "needToRevokeMessages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "chatId":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_0
    if-eqz v2, :cond_1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2049
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v1
.end method

.method public queryNotificationStatus(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 8
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;

    .line 2135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "imdn_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "sender_uri"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2140
    .local v0, "where":Ljava/lang/String;
    const/4 v1, 0x0

    .line 2141
    .local v1, "status":Lcom/sec/internal/ims/im/NotificationStatus;
    const-string v3, "notification"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 2142
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 2143
    nop

    .line 2149
    if-eqz v2, :cond_0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2143
    :cond_0
    return-object v3

    .line 2145
    :cond_1
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 2146
    const-string/jumbo v4, "status"

    .line 2147
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 2146
    invoke-static {v4}, Lcom/sec/internal/ims/im/NotificationStatus;->fromId(I)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, v4

    .line 2149
    :cond_2
    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2150
    .end local v2    # "cursor":Landroid/database/Cursor;
    return-object v1

    .line 2141
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "where":Ljava/lang/String;
    .end local v1    # "status":Lcom/sec/internal/ims/im/NotificationStatus;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "imdnId":Ljava/lang/String;
    .end local p2    # "remoteUri":Lcom/sec/ims/util/ImsUri;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2149
    .restart local v0    # "where":Ljava/lang/String;
    .restart local v1    # "status":Lcom/sec/internal/ims/im/NotificationStatus;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "imdnId":Ljava/lang/String;
    .restart local p2    # "remoteUri":Lcom/sec/ims/util/ImsUri;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4
.end method

.method public queryParticipantSet(Ljava/lang/String;)Ljava/util/Set;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;"
        }
    .end annotation

    .line 1496
    new-instance v0, Ljava/util/HashSet;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chat_id=\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->queryParticipants(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public queryParticipants([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 779
    const/4 v0, 0x0

    .line 782
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 786
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 787
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 789
    :try_start_1
    const-string/jumbo v3, "participant"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 791
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 795
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 796
    goto :goto_1

    .line 795
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 792
    :catch_0
    move-exception v2

    .line 793
    .local v2, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while querying all sessions. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 795
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 797
    :goto_1
    return-object v0

    .line 795
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 783
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v1

    .line 784
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    const/4 v2, 0x0

    return-object v2
.end method

.method public queryPendingMessageIds(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2015
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryPendingMessageIds:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2021
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND ((IFNULL("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "status"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->IRRELEVANT:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2022
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") in ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2023
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") AND IFNULL("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "direction"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    .line 2024
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 2025
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") OR (IFNULL("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "state"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") != "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "))"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2029
    .local v0, "inWhere":Ljava/lang/String;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIds(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public querySessionByChatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;
    .locals 2
    .param p1, "cid"    # Ljava/lang/String;

    .line 1174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chat_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1175
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1176
    const/4 v1, 0x0

    return-object v1

    .line 1178
    :cond_0
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ChatData;

    return-object v1
.end method

.method public querySessionByChatType(Z)Ljava/util/List;
    .locals 5
    .param p1, "isGroupChat"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "is_group_chat = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    const-string v1, "\'1\'"

    goto :goto_0

    :cond_0
    const-string v1, "\'0\'"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1163
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1164
    const/4 v1, 0x0

    return-object v1

    .line 1166
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1167
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ChatData;

    .line 1168
    .local v3, "chat":Lcom/sec/internal/ims/im/ChatData;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1169
    .end local v3    # "chat":Lcom/sec/internal/ims/im/ChatData;
    goto :goto_1

    .line 1170
    :cond_2
    return-object v1
.end method

.method public querySessionByContributionId(Ljava/lang/String;Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ChatData;
    .locals 3
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "cid"    # Ljava/lang/String;
    .param p3, "isGroupChat"    # Z

    .line 1182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "contribution_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "sim_imsi"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1184
    if-eqz p3, :cond_0

    const-string v1, "\'1\'"

    goto :goto_0

    :cond_0
    const-string v1, "\'0\'"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1185
    .local v0, "inWhere":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1186
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1187
    const/4 v2, 0x0

    return-object v2

    .line 1189
    :cond_1
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ChatData;

    return-object v2
.end method

.method public querySessionByContributionId(Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ChatData;
    .locals 3
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "isGroupChat"    # Z

    .line 1193
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "contribution_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1194
    if-eqz p2, :cond_0

    const-string v1, "\'1\'"

    goto :goto_0

    :cond_0
    const-string v1, "\'0\'"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1195
    .local v0, "inWhere":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1196
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1197
    const/4 v2, 0x0

    return-object v2

    .line 1199
    :cond_1
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ChatData;

    return-object v2
.end method

.method public querySessionByConversationId(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/ChatData;
    .locals 3
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isGroupChat"    # Z

    .line 1204
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySessionByConversationId cid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " preferredLine="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1207
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "conversation_id = \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' AND "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "is_group_chat"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1208
    if-eqz p3, :cond_0

    const-string v1, "\'1\'"

    goto :goto_0

    :cond_0
    const-string v1, "\'0\'"

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1210
    .local v0, "inWhere":Ljava/lang/String;
    if-eqz p2, :cond_1

    sget-object v1, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {p2, v1}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1211
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " AND preferred_uri = \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 1214
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " AND preferred_uri IS NULL"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1216
    :goto_1
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1217
    .local v1, "ret":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1218
    const/4 v2, 0x0

    return-object v2

    .line 1220
    :cond_2
    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ChatData;

    return-object v2
.end method

.method public querySessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ChatData;
    .locals 20
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p3, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Lcom/sec/internal/ims/im/ChatData;"
        }
    .end annotation

    .line 1255
    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySessionByParticipants chatType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, p2

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " preferredUri="

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1258
    const-string/jumbo v12, "session, participant"

    .line 1259
    .local v12, "inTable":Ljava/lang/String;
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v13, 0x0

    const-string/jumbo v1, "session"

    aput-object v1, v0, v13

    const-string v1, "chat_id"

    const/4 v14, 0x1

    aput-object v1, v0, v14

    const/4 v15, 0x2

    const-string/jumbo v2, "participant"

    aput-object v2, v0, v15

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v1, 0x4

    const-string v2, "chat_type"

    aput-object v2, v0, v1

    .line 1261
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 1259
    const-string v1, "%s.%s=%s.%s and %s=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    .line 1262
    .local v16, "inWhere":Ljava/lang/String;
    const-string/jumbo v0, "session.chat_id"

    const-string v1, "group_concat(participant.uri)"

    const-string/jumbo v2, "session.preferred_uri"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v4

    .line 1267
    .local v4, "projection":[Ljava/lang/String;
    const-string/jumbo v17, "session.chat_id"

    .line 1268
    .local v17, "groupBy":Ljava/lang/String;
    const/16 v18, 0x0

    .line 1270
    .local v18, "chatId":Ljava/lang/String;
    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, v16

    move-object/from16 v5, v17

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1271
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    if-nez v1, :cond_1

    .line 1272
    nop

    .line 1294
    if-eqz v1, :cond_0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1272
    :cond_0
    return-object v0

    .line 1274
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1275
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1276
    .local v2, "sessionPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1277
    .local v3, "p":Ljava/lang/String;
    if-nez v3, :cond_2

    .line 1278
    goto :goto_0

    .line 1281
    :cond_2
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1282
    .local v5, "comp":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v14, v6

    move v15, v13

    :goto_1
    if-ge v15, v14, :cond_3

    aget-object v19, v6, v15

    .line 1283
    .local v19, "str":Ljava/lang/String;
    invoke-static/range {v19 .. v19}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1282
    nop

    .end local v19    # "str":Ljava/lang/String;
    add-int/lit8 v15, v15, 0x1

    const/4 v0, 0x0

    goto :goto_1

    .line 1285
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "querySessionByParticipants compare participants="

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1288
    invoke-interface {v8, v5}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {v7, v9, v2}, Lcom/sec/internal/ims/im/ImPersister;->matchPreferredUri(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1289
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v6, v0

    .line 1290
    .end local v18    # "chatId":Ljava/lang/String;
    .local v6, "chatId":Ljava/lang/String;
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Chat found:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1291
    goto :goto_2

    .line 1270
    .end local v2    # "sessionPrefUri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "p":Ljava/lang/String;
    .end local v5    # "comp":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v18, v6

    goto :goto_3

    .line 1293
    .end local v6    # "chatId":Ljava/lang/String;
    .restart local v18    # "chatId":Ljava/lang/String;
    :cond_4
    const/4 v0, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x2

    goto :goto_0

    .line 1274
    :cond_5
    move-object/from16 v6, v18

    .line 1294
    .end local v18    # "chatId":Ljava/lang/String;
    .restart local v6    # "chatId":Ljava/lang/String;
    :goto_2
    const/4 v0, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1296
    .end local v1    # "cursor":Landroid/database/Cursor;
    if-nez v6, :cond_6

    .line 1297
    return-object v0

    .line 1300
    :cond_6
    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByChatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    return-object v0

    .line 1270
    .end local v6    # "chatId":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v18    # "chatId":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, v0

    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v12    # "inTable":Ljava/lang/String;
    .end local v16    # "inWhere":Ljava/lang/String;
    .end local v17    # "groupBy":Ljava/lang/String;
    .end local v18    # "chatId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p3    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    :goto_3
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1294
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v12    # "inTable":Ljava/lang/String;
    .restart local v16    # "inWhere":Ljava/lang/String;
    .restart local v17    # "groupBy":Ljava/lang/String;
    .restart local v18    # "chatId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .restart local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .restart local p3    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    :catchall_2
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method public querySessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;
    .locals 20
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p3, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "imsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/im/ChatData;"
        }
    .end annotation

    .line 1305
    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySessionByParticipants chatType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v10, p2

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, " preferredUri="

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1307
    const-string/jumbo v12, "session, participant"

    .line 1308
    .local v12, "inTable":Ljava/lang/String;
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v13, 0x0

    const-string/jumbo v1, "session"

    aput-object v1, v0, v13

    const-string v1, "chat_id"

    const/4 v14, 0x1

    aput-object v1, v0, v14

    const/4 v15, 0x2

    const-string/jumbo v2, "participant"

    aput-object v2, v0, v15

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v1, 0x4

    const-string v2, "chat_type"

    aput-object v2, v0, v1

    .line 1310
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const/4 v1, 0x6

    const-string/jumbo v2, "sim_imsi"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    aput-object p4, v0, v1

    .line 1308
    const-string v1, "%s.%s=%s.%s and %s=%s and %s=%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    .line 1311
    .local v16, "inWhere":Ljava/lang/String;
    const-string/jumbo v0, "session.chat_id"

    const-string v1, "group_concat(participant.uri)"

    const-string/jumbo v2, "session.preferred_uri"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v4

    .line 1316
    .local v4, "projection":[Ljava/lang/String;
    const-string/jumbo v17, "session.chat_id"

    .line 1317
    .local v17, "groupBy":Ljava/lang/String;
    const/16 v18, 0x0

    .line 1319
    .local v18, "chatId":Ljava/lang/String;
    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object v2, v12

    move-object/from16 v3, v16

    move-object/from16 v5, v17

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1320
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    if-nez v1, :cond_1

    .line 1321
    nop

    .line 1343
    if-eqz v1, :cond_0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1321
    :cond_0
    return-object v0

    .line 1323
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 1324
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 1325
    .local v2, "sessionPrefUri":Lcom/sec/ims/util/ImsUri;
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1326
    .local v3, "p":Ljava/lang/String;
    if-nez v3, :cond_2

    .line 1327
    goto :goto_0

    .line 1330
    :cond_2
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1331
    .local v5, "comp":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v14, v6

    move v15, v13

    :goto_1
    if-ge v15, v14, :cond_3

    aget-object v19, v6, v15

    .line 1332
    .local v19, "str":Ljava/lang/String;
    invoke-static/range {v19 .. v19}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1331
    nop

    .end local v19    # "str":Ljava/lang/String;
    add-int/lit8 v15, v15, 0x1

    const/4 v0, 0x0

    goto :goto_1

    .line 1334
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "querySessionByParticipants compare participants="

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    invoke-interface {v8, v5}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {v7, v9, v2}, Lcom/sec/internal/ims/im/ImPersister;->matchPreferredUri(Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/util/ImsUri;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1338
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v6, v0

    .line 1339
    .end local v18    # "chatId":Ljava/lang/String;
    .local v6, "chatId":Ljava/lang/String;
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Chat found:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1340
    goto :goto_2

    .line 1319
    .end local v2    # "sessionPrefUri":Lcom/sec/ims/util/ImsUri;
    .end local v3    # "p":Ljava/lang/String;
    .end local v5    # "comp":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v18, v6

    goto :goto_3

    .line 1342
    .end local v6    # "chatId":Ljava/lang/String;
    .restart local v18    # "chatId":Ljava/lang/String;
    :cond_4
    const/4 v0, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x2

    goto :goto_0

    .line 1323
    :cond_5
    move-object/from16 v6, v18

    .line 1343
    .end local v18    # "chatId":Ljava/lang/String;
    .restart local v6    # "chatId":Ljava/lang/String;
    :goto_2
    const/4 v0, 0x0

    invoke-static {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1345
    .end local v1    # "cursor":Landroid/database/Cursor;
    if-nez v6, :cond_6

    .line 1346
    return-object v0

    .line 1349
    :cond_6
    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByChatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    return-object v0

    .line 1319
    .end local v6    # "chatId":Ljava/lang/String;
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v18    # "chatId":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v2, v0

    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local v12    # "inTable":Ljava/lang/String;
    .end local v16    # "inWhere":Ljava/lang/String;
    .end local v17    # "groupBy":Ljava/lang/String;
    .end local v18    # "chatId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p3    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    .end local p4    # "imsi":Ljava/lang/String;
    :goto_3
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1343
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local v12    # "inTable":Ljava/lang/String;
    .restart local v16    # "inWhere":Ljava/lang/String;
    .restart local v17    # "groupBy":Ljava/lang/String;
    .restart local v18    # "chatId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .restart local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .restart local p3    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    .restart local p4    # "imsi":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object v3, v0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method public querySessionForAutoRejoin()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1140
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(status = \'1\' OR status = \'3\' OR status = \'4\') AND chat_type in ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 1143
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/sec/internal/ims/im/ChatData$ChatType;->CLOSED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 1144
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1146
    .local v0, "inWhere":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1148
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v2, "chat_id"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v3, "session"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, v0

    invoke-direct/range {v2 .. v7}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1151
    .local v2, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 1152
    nop

    .line 1157
    if-eqz v2, :cond_0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1152
    :cond_0
    return-object v1

    .line 1154
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 1155
    const/4 v4, 0x0

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1157
    :cond_2
    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1158
    .end local v2    # "cursor":Landroid/database/Cursor;
    return-object v1

    .line 1148
    .restart local v2    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v3

    .end local v0    # "inWhere":Ljava/lang/String;
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1157
    .restart local v0    # "inWhere":Ljava/lang/String;
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4
.end method

.method public querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 706
    const/4 v0, 0x0

    .line 709
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImPersister;->mDatabaseHelper:Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 713
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 714
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 716
    :try_start_1
    const-string/jumbo v3, "session"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v9, p4

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 718
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->setTransactionSuccessful(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 722
    nop

    :goto_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 723
    goto :goto_1

    .line 722
    :catchall_0
    move-exception v2

    goto :goto_2

    .line 719
    :catch_0
    move-exception v2

    .line 720
    .local v2, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v3, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQL exception while querying all sessions. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 722
    nop

    .end local v2    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 724
    :goto_1
    return-object v0

    .line 722
    :goto_2
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImPersister;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v2

    .line 710
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v1

    .line 711
    .local v1, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v2, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQLiteDiskIOException : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 712
    const/4 v2, 0x0

    return-object v2
.end method

.method public querySessions(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .param p1, "inWhere"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/ChatData;",
            ">;"
        }
    .end annotation

    .line 958
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 960
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    const-string/jumbo v2, "session"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 962
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 963
    nop

    .line 968
    if-eqz v1, :cond_0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 963
    :cond_0
    return-object v0

    .line 965
    :cond_1
    :goto_0
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 966
    invoke-static {v1}, Lcom/sec/internal/ims/im/ImPersister;->makeSession(Landroid/database/Cursor;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 968
    :cond_2
    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 969
    .end local v1    # "cursor":Landroid/database/Cursor;
    return-object v0

    .line 960
    .restart local v1    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "inWhere":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 968
    .restart local v0    # "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ChatData;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "inWhere":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method public updateChat(Lcom/sec/internal/ims/im/ChatData;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 2674
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 2675
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->insertSession(Lcom/sec/internal/ims/im/ChatData;)V

    goto :goto_0

    .line 2676
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_1

    .line 2677
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->onSessionUpdated(Lcom/sec/internal/ims/im/ChatData;)V

    goto :goto_0

    .line 2678
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_2

    .line 2679
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteSession(Lcom/sec/internal/ims/im/ChatData;)V

    .line 2681
    :cond_2
    :goto_0
    return-void
.end method

.method public updateDesiredNotificationStatusAsDisplayed(Ljava/util/Collection;IJ)V
    .locals 7
    .param p2, "status"    # I
    .param p3, "displayTime"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;IJ)V"
        }
    .end annotation

    .line 2460
    .local p1, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateDesiredNotificationStatusAsDisplayed: messages="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " displayTime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id in ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-static {v2, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2464
    .local v0, "where":Ljava/lang/String;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 2465
    .local v3, "cv":Landroid/content/ContentValues;
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "disposition_notification_status"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2466
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "displayed_timestamp"

    invoke-virtual {v3, v5, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 2468
    const-string v4, "message"

    invoke-direct {p0, v4, v3, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 2470
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") AND IFNULL("

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v1, "status"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", 4) != "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2471
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2472
    .local v2, "where2":Ljava/lang/String;
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 2473
    .local v5, "cv2":Landroid/content/ContentValues;
    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2475
    invoke-direct {p0, v4, v5, v2}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;)V

    .line 2476
    return-void
.end method

.method public updateImsi(Ljava/lang/String;Ljava/lang/String;)V
    .locals 11
    .param p1, "ownPhoneNumber"    # Ljava/lang/String;
    .param p2, "ownImsi"    # Ljava/lang/String;

    .line 2322
    sget-object v0, Lcom/sec/internal/ims/im/ImPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "updateImsi: phoneNumber= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , imsi= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 2323
    new-instance v0, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string/jumbo v4, "own_sim_imsi = ?"

    invoke-direct {v0, v4, v2}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2326
    .local v0, "where":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    const/4 v2, 0x0

    .line 2327
    .local v2, "oldImsi":Ljava/lang/String;
    const-string/jumbo v4, "sim_imsi"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v6, "session"

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, p0

    move-object v7, v0

    invoke-direct/range {v5 .. v10}, Lcom/sec/internal/ims/im/ImPersister;->query(Ljava/lang/String;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    .line 2330
    .local v5, "cur":Landroid/database/Cursor;
    const/4 v6, 0x0

    if-nez v5, :cond_1

    .line 2336
    if-eqz v5, :cond_0

    invoke-static {v6, v5}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2331
    :cond_0
    return-void

    .line 2333
    :cond_1
    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2334
    invoke-interface {v5, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, v7

    .line 2336
    :cond_2
    invoke-static {v6, v5}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2337
    .end local v5    # "cur":Landroid/database/Cursor;
    if-eqz v2, :cond_3

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 2338
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 2339
    .local v5, "cv":Landroid/content/ContentValues;
    invoke-virtual {v5, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2340
    new-instance v6, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;

    new-array v1, v1, [Ljava/lang/String;

    aput-object v2, v1, v3

    const-string/jumbo v3, "sim_imsi = ?"

    invoke-direct {v6, v3, v1}, Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;-><init>(Ljava/lang/String;[Ljava/lang/String;)V

    const-string v1, "message"

    invoke-direct {p0, v1, v5, v6}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;)V

    .line 2343
    .end local v5    # "cv":Landroid/content/ContentValues;
    :cond_3
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 2344
    .local v1, "values":Landroid/content/ContentValues;
    invoke-virtual {v1, v4, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2345
    const-string/jumbo v3, "session"

    invoke-direct {p0, v3, v1, v0}, Lcom/sec/internal/ims/im/ImPersister;->update(Ljava/lang/String;Landroid/content/ContentValues;Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;)V

    .line 2346
    return-void

    .line 2327
    .end local v1    # "values":Landroid/content/ContentValues;
    .local v5, "cur":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "where":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .end local v2    # "oldImsi":Ljava/lang/String;
    .end local v5    # "cur":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .end local p1    # "ownPhoneNumber":Ljava/lang/String;
    .end local p2    # "ownImsi":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2336
    .restart local v0    # "where":Lcom/sec/internal/ims/im/ImPersister$WhereClauseArgs;
    .restart local v2    # "oldImsi":Ljava/lang/String;
    .restart local v5    # "cur":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister;
    .restart local p1    # "ownPhoneNumber":Ljava/lang/String;
    .restart local p2    # "ownImsi":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v1, v5}, Lcom/sec/internal/ims/im/ImPersister;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3
.end method

.method public updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 2684
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_1

    .line 2685
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->insertMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2686
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_0

    .line 2687
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->insertMessageNotification(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2689
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnRecRouteList()Ljava/util/List;

    move-result-object v0

    .line 2690
    .local v0, "imdnRecRoutes":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 2691
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->insertImdnRecRoute(Ljava/util/Collection;I)V

    goto :goto_0

    .line 2693
    .end local v0    # "imdnRecRoutes":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_2

    .line 2694
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->onMessageUpdated(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2695
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_3

    .line 2696
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->onMessageNotificationUpdated(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_1

    .line 2693
    :cond_2
    :goto_0
    nop

    .line 2699
    :cond_3
    :goto_1
    return-void
.end method

.method public updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation

    .line 2712
    .local p1, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 2713
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {p0, v1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2714
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 2715
    :cond_0
    return-void
.end method

.method public updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 2702
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 2703
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->insertParticipant(Lcom/sec/internal/ims/im/ImParticipant;)V

    goto :goto_0

    .line 2704
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_1

    .line 2705
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteParticipant(Lcom/sec/internal/ims/im/ImParticipant;)V

    goto :goto_0

    .line 2706
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_2

    .line 2707
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->onParticipantUpdated(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 2709
    :cond_2
    :goto_0
    return-void
.end method

.method public updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;",
            "Lcom/sec/internal/ims/im/ImCache$ImCacheAction;",
            ")V"
        }
    .end annotation

    .line 2718
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_0

    .line 2719
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->insertParticipant(Ljava/util/Collection;)V

    goto :goto_0

    .line 2720
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_1

    .line 2721
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteParticipant(Ljava/util/Collection;)V

    goto :goto_0

    .line 2722
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    if-ne p2, v0, :cond_2

    .line 2723
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister;->onParticipantUpdated(Ljava/util/Collection;)V

    .line 2725
    :cond_2
    :goto_0
    return-void
.end method
