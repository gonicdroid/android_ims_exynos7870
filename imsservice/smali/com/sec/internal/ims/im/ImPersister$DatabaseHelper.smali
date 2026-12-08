.class Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "ImPersister.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/im/ImPersister;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DatabaseHelper"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 287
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

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 245
    const-string/jumbo v0, "rcsim.db"

    const/4 v1, 0x0

    const/16 v2, 0x1a

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 246
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->mContext:Landroid/content/Context;

    .line 247
    return-void
.end method

.method private createTable(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .param p1, "tableName"    # Ljava/lang/String;

    .line 651
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "imdnrecroute"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_1
    const-string/jumbo v0, "session"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v0, "message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto :goto_1

    :sswitch_3
    const-string/jumbo v0, "participant"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_4
    const-string v0, "notification"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_5

    if-eq v0, v4, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    .line 663
    const-string v0, ""

    return-object v0

    .line 661
    :cond_1
    const-string v0, "CREATE TABLE notification(id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT, sender_uri TEXT,status INTEGER DEFAULT 0,timestamp LONG);"

    return-object v0

    .line 659
    :cond_2
    const-string v0, "CREATE TABLE imdnrecroute(_id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT,uri TEXT,alias TEXT);"

    return-object v0

    .line 657
    :cond_3
    const-string v0, "CREATE TABLE participant(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,status INTEGER,type INTEGER,uri TEXT,alias TEXT);"

    return-object v0

    .line 655
    :cond_4
    const-string v0, "CREATE TABLE message(_id INTEGER PRIMARY KEY AUTOINCREMENT,is_filetransfer INTEGER,direction INTEGER,chat_id TEXT NOT NULL,remote_uri TEXT,sender_alias TEXT,content_type TEXT,inserted_timestamp LONG,ext_info TEXT,body TEXT,suggestion TEXT,notification_disposition_mask INTEGER,notification_status INTEGER DEFAULT 0,disposition_notification_status INTEGER DEFAULT 0,sent_timestamp LONG,delivered_timestamp LONG,displayed_timestamp LONG,message_type INTEGER,message_isslm INTEGER,status INTEGER,not_displayed_counter INTEGER,imdn_message_id TEXT, imdn_original_to TEXT, conversation_id TEXT, contribution_id TEXT, file_path TEXT,file_name TEXT,file_size LONG,file_transfer_id TEXT,state INTEGER,reason INTEGER,bytes_transf LONG,ft_status INTEGER,thumbnail_path TEXT,is_resumable INTEGER,transfer_mech INTEGER DEFAULT 0,data_url TEXT,request_message_id TEXT,is_resizable INTEGER DEFAULT 0,is_broadcast_msg INTEGER DEFAULT 0,is_vm2txt_msg INTEGER DEFAULT 0,extra_ft INTEGER DEFAULT 0,flag_mask INTEGER DEFAULT 0,revocation_status INTEGER DEFAULT 0,sim_imsi TEXT DEFAULT \'\',device_id TEXT DEFAULT NULL,file_disposition INTEGER,playing_length INTEGER DEFAULT 0,maap_traffic_type TEXT DEFAULT NULL,messaging_tech INTEGER DEFAULT 0);"

    return-object v0

    .line 653
    :cond_5
    const-string v0, "CREATE TABLE session(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,own_sim_imsi TEXT,own_group_alias TEXT,direction INTEGER, chat_type INTEGER, conversation_id TEXT, contribution_id TEXT, is_group_chat INTEGER,is_ft_group_chat INTEGER DEFAULT 1, status INTEGER,subject TEXT,is_muted INTEGER,max_participants_count INTEGER,imdn_notifications_availability INTEGER DEFAULT 1, session_uri TEXT DEFAULT NULL,is_broadcast_msg INTEGER, inserted_time_stamp LONG, preferred_uri TEXT DEFAULT NULL,is_reusable INTEGER DEFAULT 1,subject_participant TEXT DEFAULT NULL,subject_timestamp LONG,icon_path TEXT DEFAULT NULL,icon_participant TEXT DEFAULT NULL,icon_timestamp LONG,icon_uri TEXT DEFAULT NULL,sim_imsi TEXT DEFAULT NULL,is_chatbot_role INTEGER DEFAULT 0);"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x237a88eb -> :sswitch_4
        0x2dbdef33 -> :sswitch_3
        0x38eb0007 -> :sswitch_2
        0x76508296 -> :sswitch_1
        0x7fdaa667 -> :sswitch_0
    .end sparse-switch
.end method

.method private createView(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 588
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "createView()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    const-string v0, "CREATE VIEW IF NOT EXISTS chatmessageview AS SELECT _id,_id AS msg_id,chat_id AS chat_id,replace(remote_uri, \'tel:\', \'\') AS contact,body AS content,inserted_timestamp AS timestamp,sent_timestamp AS timestamp_sent,delivered_timestamp AS timestamp_delivered,displayed_timestamp AS timestamp_displayed,content_type AS mime_type,status AS status,null AS reason_code,status AS read_status,direction AS direction,delivered_timestamp AS expired_delivery FROM message WHERE is_filetransfer = 0 AND message_type < 3"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 590
    const-string v0, "CREATE VIEW IF NOT EXISTS filetransferview AS SELECT _id,_id AS ft_id,chat_id AS chat_id,replace(remote_uri, \'tel:\', \'\') AS contact,file_path AS file,file_name AS filename,content_type AS mime_type,thumbnail_path AS fileicon,thumbnail_path AS fileicon_mime_type,direction AS direction,file_size AS filesize,bytes_transf AS transferred,inserted_timestamp AS timestamp,sent_timestamp AS timestamp_sent,delivered_timestamp AS timestamp_delivered,displayed_timestamp AS timestamp_displayed,state||\';\'||direction AS state,reason AS reason_code,status AS read_status,null AS file_expiration,null AS fileicon_expiration,delivered_timestamp AS expired_delivery FROM message WHERE is_filetransfer = 1"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 591
    return-void
.end method

.method private updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 13
    .param p1, "table"    # Ljava/lang/String;
    .param p2, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 594
    const-string v0, ","

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_bkp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 595
    .local v1, "bkpTable":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pragma table_info("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 596
    .local v2, "pragma":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SELECT "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 597
    .local v3, "selectQry":Ljava/lang/StringBuilder;
    new-instance v4, Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "INSERT INTO "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 598
    .local v4, "insertQry":Ljava/lang/StringBuilder;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 600
    .local v5, "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v6, 0x0

    .line 601
    .local v6, "updateTable":Z
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 602
    const/4 v7, 0x0

    :try_start_0
    invoke-virtual {p2, v2, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 603
    .local v8, "bkpCursor":Landroid/database/Cursor;
    if-eqz v8, :cond_8

    :try_start_1
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v9

    if-gtz v9, :cond_0

    goto/16 :goto_1

    .line 610
    :cond_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-string v10, "name"

    if-eqz v9, :cond_2

    .line 612
    :cond_1
    :try_start_2
    invoke-interface {v8, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 613
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-nez v9, :cond_1

    .line 615
    :cond_2
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ALTER TABLE "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " RENAME TO "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2, v9}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 617
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->createTable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p2, v9}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 618
    invoke-virtual {p2, v2, v7}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 620
    .local v9, "cursor":Landroid/database/Cursor;
    if-eqz v9, :cond_5

    .line 621
    :try_start_3
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_5

    .line 623
    :cond_3
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    invoke-interface {v9, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 624
    .local v11, "column":Ljava/lang/String;
    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 625
    const/4 v6, 0x1

    .line 626
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 629
    :cond_4
    invoke-interface {v9}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v12, :cond_3

    goto :goto_0

    .line 618
    .end local v11    # "column":Ljava/lang/String;
    :catchall_0
    move-exception v0

    .end local v1    # "bkpTable":Ljava/lang/String;
    .end local v2    # "pragma":Ljava/lang/String;
    .end local v3    # "selectQry":Ljava/lang/StringBuilder;
    .end local v4    # "insertQry":Ljava/lang/StringBuilder;
    .end local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v6    # "updateTable":Z
    .end local v8    # "bkpCursor":Landroid/database/Cursor;
    .end local v9    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "table":Ljava/lang/String;
    .end local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 632
    .restart local v1    # "bkpTable":Ljava/lang/String;
    .restart local v2    # "pragma":Ljava/lang/String;
    .restart local v3    # "selectQry":Ljava/lang/StringBuilder;
    .restart local v4    # "insertQry":Ljava/lang/StringBuilder;
    .restart local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v6    # "updateTable":Z
    .restart local v8    # "bkpCursor":Landroid/database/Cursor;
    .restart local v9    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "table":Ljava/lang/String;
    .restart local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_1
    move-exception v7

    :try_start_5
    invoke-static {v0, v9}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "bkpTable":Ljava/lang/String;
    .end local v2    # "pragma":Ljava/lang/String;
    .end local v3    # "selectQry":Ljava/lang/StringBuilder;
    .end local v4    # "insertQry":Ljava/lang/StringBuilder;
    .end local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v6    # "updateTable":Z
    .end local v8    # "bkpCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "table":Ljava/lang/String;
    .end local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    throw v7

    .restart local v1    # "bkpTable":Ljava/lang/String;
    .restart local v2    # "pragma":Ljava/lang/String;
    .restart local v3    # "selectQry":Ljava/lang/StringBuilder;
    .restart local v4    # "insertQry":Ljava/lang/StringBuilder;
    .restart local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v6    # "updateTable":Z
    .restart local v8    # "bkpCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "table":Ljava/lang/String;
    .restart local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :cond_5
    :goto_0
    if-eqz v9, :cond_6

    invoke-static {v7, v9}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 633
    .end local v9    # "cursor":Landroid/database/Cursor;
    :cond_6
    if-eqz v6, :cond_7

    .line 634
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 635
    const-string v0, " FROM "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 637
    const-string v0, ") "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 638
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Update table: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 639
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 641
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "DROP TABLE "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 642
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 643
    :try_start_6
    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catch Landroid/database/SQLException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 646
    .end local v8    # "bkpCursor":Landroid/database/Cursor;
    goto :goto_2

    .line 604
    .restart local v8    # "bkpCursor":Landroid/database/Cursor;
    :cond_8
    :goto_1
    :try_start_7
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " doesn\'t exist"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->createTable(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 606
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 643
    if-eqz v8, :cond_9

    :try_start_8
    invoke-static {v7, v8}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_8
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 646
    :cond_9
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 607
    return-void

    .line 602
    :catchall_2
    move-exception v0

    .end local v1    # "bkpTable":Ljava/lang/String;
    .end local v2    # "pragma":Ljava/lang/String;
    .end local v3    # "selectQry":Ljava/lang/StringBuilder;
    .end local v4    # "insertQry":Ljava/lang/StringBuilder;
    .end local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v6    # "updateTable":Z
    .end local v8    # "bkpCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "table":Ljava/lang/String;
    .end local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 643
    .restart local v1    # "bkpTable":Ljava/lang/String;
    .restart local v2    # "pragma":Ljava/lang/String;
    .restart local v3    # "selectQry":Ljava/lang/StringBuilder;
    .restart local v4    # "insertQry":Ljava/lang/StringBuilder;
    .restart local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v6    # "updateTable":Z
    .restart local v8    # "bkpCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "table":Ljava/lang/String;
    .restart local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_3
    move-exception v7

    if-eqz v8, :cond_a

    :try_start_a
    invoke-static {v0, v8}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "bkpTable":Ljava/lang/String;
    .end local v2    # "pragma":Ljava/lang/String;
    .end local v3    # "selectQry":Ljava/lang/StringBuilder;
    .end local v4    # "insertQry":Ljava/lang/StringBuilder;
    .end local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v6    # "updateTable":Z
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "table":Ljava/lang/String;
    .end local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :cond_a
    throw v7
    :try_end_a
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 646
    .end local v8    # "bkpCursor":Landroid/database/Cursor;
    .restart local v1    # "bkpTable":Ljava/lang/String;
    .restart local v2    # "pragma":Ljava/lang/String;
    .restart local v3    # "selectQry":Ljava/lang/StringBuilder;
    .restart local v4    # "insertQry":Ljava/lang/StringBuilder;
    .restart local v5    # "bkpTableColumns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v6    # "updateTable":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "table":Ljava/lang/String;
    .restart local p2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_4
    move-exception v0

    goto :goto_3

    .line 643
    :catch_0
    move-exception v0

    .line 644
    .local v0, "sqe":Landroid/database/SQLException;
    :try_start_b
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "SQL Exception while updating "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 646
    nop

    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_2
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 647
    nop

    .line 648
    return-void

    .line 646
    :goto_3
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v0
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 257
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DatabaseHelper onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    const-string v0, "CREATE TABLE session(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,own_sim_imsi TEXT,own_group_alias TEXT,direction INTEGER, chat_type INTEGER, conversation_id TEXT, contribution_id TEXT, is_group_chat INTEGER,is_ft_group_chat INTEGER DEFAULT 1, status INTEGER,subject TEXT,is_muted INTEGER,max_participants_count INTEGER,imdn_notifications_availability INTEGER DEFAULT 1, session_uri TEXT DEFAULT NULL,is_broadcast_msg INTEGER, inserted_time_stamp LONG, preferred_uri TEXT DEFAULT NULL,is_reusable INTEGER DEFAULT 1,subject_participant TEXT DEFAULT NULL,subject_timestamp LONG,icon_path TEXT DEFAULT NULL,icon_participant TEXT DEFAULT NULL,icon_timestamp LONG,icon_uri TEXT DEFAULT NULL,sim_imsi TEXT DEFAULT NULL,is_chatbot_role INTEGER DEFAULT 0);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 259
    const-string v0, "CREATE TABLE message(_id INTEGER PRIMARY KEY AUTOINCREMENT,is_filetransfer INTEGER,direction INTEGER,chat_id TEXT NOT NULL,remote_uri TEXT,sender_alias TEXT,content_type TEXT,inserted_timestamp LONG,ext_info TEXT,body TEXT,suggestion TEXT,notification_disposition_mask INTEGER,notification_status INTEGER DEFAULT 0,disposition_notification_status INTEGER DEFAULT 0,sent_timestamp LONG,delivered_timestamp LONG,displayed_timestamp LONG,message_type INTEGER,message_isslm INTEGER,status INTEGER,not_displayed_counter INTEGER,imdn_message_id TEXT, imdn_original_to TEXT, conversation_id TEXT, contribution_id TEXT, file_path TEXT,file_name TEXT,file_size LONG,file_transfer_id TEXT,state INTEGER,reason INTEGER,bytes_transf LONG,ft_status INTEGER,thumbnail_path TEXT,is_resumable INTEGER,transfer_mech INTEGER DEFAULT 0,data_url TEXT,request_message_id TEXT,is_resizable INTEGER DEFAULT 0,is_broadcast_msg INTEGER DEFAULT 0,is_vm2txt_msg INTEGER DEFAULT 0,extra_ft INTEGER DEFAULT 0,flag_mask INTEGER DEFAULT 0,revocation_status INTEGER DEFAULT 0,sim_imsi TEXT DEFAULT \'\',device_id TEXT DEFAULT NULL,file_disposition INTEGER,playing_length INTEGER DEFAULT 0,maap_traffic_type TEXT DEFAULT NULL,messaging_tech INTEGER DEFAULT 0);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 260
    const-string v0, "CREATE TABLE participant(_id INTEGER PRIMARY KEY AUTOINCREMENT,chat_id TEXT,status INTEGER,type INTEGER,uri TEXT,alias TEXT);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 261
    const-string v0, "CREATE TABLE imdnrecroute(_id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT,uri TEXT,alias TEXT);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 262
    const-string v0, "CREATE TABLE notification(id INTEGER PRIMARY KEY AUTOINCREMENT,message_id INTEGER DEFAULT 0,imdn_id TEXT, sender_uri TEXT,status INTEGER DEFAULT 0,timestamp LONG);"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 263
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->createView(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 264
    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 3
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .line 579
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "db downgrade : oldVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " newVersion="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    const-string/jumbo v0, "session"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 581
    const-string v0, "message"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 582
    const-string/jumbo v0, "participant"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 583
    const-string v0, "imdnrecroute"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 584
    const-string v0, "notification"

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->updateTable(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 585
    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 2
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 251
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DatabaseHelper onOpen()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 253
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 10
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .line 268
    const-string v0, "message_id column already exists"

    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "db upgrade: oldVersion="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " newVersion="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    const-string/jumbo v1, "pragma table_info(session)"

    .line 270
    .local v1, "pragma":Ljava/lang/String;
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 271
    .local v2, "columnNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p1, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 272
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_3

    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_3

    .line 273
    :goto_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 274
    const-string v5, "name"

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 275
    .local v5, "column":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 276
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 278
    .end local v5    # "column":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 283
    :cond_1
    const-string/jumbo v5, "preferred_uri"

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 284
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v6, "column preferred_uri for ims6 does not exist"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    const/4 p2, 0x1

    .line 287
    :cond_2
    :try_start_2
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_0

    .line 289
    .end local v4    # "cursor":Landroid/database/Cursor;
    goto :goto_1

    .line 280
    .restart local v4    # "cursor":Landroid/database/Cursor;
    :cond_3
    :try_start_3
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v5

    const-string v6, "SESSION_TABLE doesn\'t exist"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 287
    if-eqz v4, :cond_4

    :try_start_4
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Landroid/database/SQLException; {:try_start_4 .. :try_end_4} :catch_0

    .line 281
    :cond_4
    return-void

    .line 271
    :catchall_0
    move-exception v3

    .end local v1    # "pragma":Ljava/lang/String;
    .end local v2    # "columnNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local p2    # "oldVersion":I
    .end local p3    # "newVersion":I
    :try_start_5
    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 287
    .restart local v1    # "pragma":Ljava/lang/String;
    .restart local v2    # "columnNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p2    # "oldVersion":I
    .restart local p3    # "newVersion":I
    :catchall_1
    move-exception v5

    if-eqz v4, :cond_5

    :try_start_6
    invoke-static {v3, v4}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "pragma":Ljava/lang/String;
    .end local v2    # "columnNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .end local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local p2    # "oldVersion":I
    .end local p3    # "newVersion":I
    :cond_5
    throw v5
    :try_end_6
    .catch Landroid/database/SQLException; {:try_start_6 .. :try_end_6} :catch_0

    .end local v4    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "pragma":Ljava/lang/String;
    .restart local v2    # "columnNames":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;
    .restart local p1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p2    # "oldVersion":I
    .restart local p3    # "newVersion":I
    :catch_0
    move-exception v3

    .line 288
    .local v3, "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL Exception while querying pragma : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_1
    const/4 v3, 0x1

    if-ne p2, v3, :cond_6

    .line 293
    :try_start_7
    const-string v3, "ALTER TABLE session ADD COLUMN preferred_uri TEXT DEFAULT NULL"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_7
    .catch Landroid/database/SQLException; {:try_start_7 .. :try_end_7} :catch_1

    .line 297
    goto :goto_2

    .line 295
    :catch_1
    move-exception v3

    .line 296
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "preferred_uri column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_2
    :try_start_8
    const-string v3, "ALTER TABLE session ADD COLUMN own_group_alias TEXT DEFAULT NULL"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_8
    .catch Landroid/database/SQLException; {:try_start_8 .. :try_end_8} :catch_2

    .line 304
    goto :goto_3

    .line 302
    :catch_2
    move-exception v3

    .line 303
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "own_group_alias column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 305
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_3
    const/4 p2, 0x2

    .line 308
    :cond_6
    const/4 v3, 0x2

    if-ne p2, v3, :cond_7

    .line 310
    :try_start_9
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->createView(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_9
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_9 .. :try_end_9} :catch_3

    .line 313
    goto :goto_4

    .line 311
    :catch_3
    move-exception v3

    .line 312
    .local v3, "e":Landroid/database/sqlite/SQLiteException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to create view: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    .end local v3    # "e":Landroid/database/sqlite/SQLiteException;
    :goto_4
    const/4 p2, 0x3

    .line 317
    :cond_7
    const/4 v3, 0x3

    if-ne p2, v3, :cond_8

    .line 319
    :try_start_a
    const-string v3, "ALTER TABLE message ADD COLUMN extra_ft INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_a
    .catch Landroid/database/SQLException; {:try_start_a .. :try_end_a} :catch_4

    .line 323
    goto :goto_5

    .line 321
    :catch_4
    move-exception v3

    .line 322
    .local v3, "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "extra_ft column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_5
    const/4 p2, 0x4

    .line 327
    :cond_8
    const/4 v3, 0x4

    if-ne p2, v3, :cond_9

    .line 329
    :try_start_b
    const-string v3, "ALTER TABLE message ADD COLUMN contribution_id  TEXT DEFAULT NULL;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 331
    const-string v3, "ALTER TABLE message ADD COLUMN conversation_id  TEXT DEFAULT NULL;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_b
    .catch Landroid/database/SQLException; {:try_start_b .. :try_end_b} :catch_5

    .line 335
    goto :goto_6

    .line 333
    :catch_5
    move-exception v3

    .line 334
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "conversation_id or contribution_id column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_6
    const/4 p2, 0x5

    .line 339
    :cond_9
    const/4 v3, 0x5

    if-ne p2, v3, :cond_a

    .line 340
    const/4 p2, 0x6

    .line 343
    :cond_a
    const/4 v3, 0x6

    if-ne p2, v3, :cond_b

    .line 345
    :try_start_c
    const-string v3, "ALTER TABLE message ADD COLUMN device_id TEXT DEFAULT NULL"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_c
    .catch Landroid/database/SQLException; {:try_start_c .. :try_end_c} :catch_6

    .line 349
    goto :goto_7

    .line 347
    :catch_6
    move-exception v3

    .line 348
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "device_id column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_7
    const/4 p2, 0x7

    .line 353
    :cond_b
    const/4 v3, 0x7

    if-ne p2, v3, :cond_c

    .line 355
    :try_start_d
    const-string v3, "ALTER TABLE session ADD COLUMN is_reusable INTEGER DEFAULT 1"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_d
    .catch Landroid/database/SQLException; {:try_start_d .. :try_end_d} :catch_7

    .line 359
    goto :goto_8

    .line 357
    :catch_7
    move-exception v3

    .line 358
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "is_reusable column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_8
    const/16 p2, 0x8

    .line 363
    :cond_c
    const/16 v3, 0x8

    if-ne p2, v3, :cond_d

    .line 365
    const/16 p2, 0x9

    .line 368
    :cond_d
    const/16 v3, 0x9

    if-ne p2, v3, :cond_e

    .line 370
    :try_start_e
    const-string v3, "ALTER TABLE session ADD COLUMN inserted_time_stamp  LONG ;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_e
    .catch Landroid/database/SQLException; {:try_start_e .. :try_end_e} :catch_8

    .line 374
    goto :goto_9

    .line 372
    :catch_8
    move-exception v3

    .line 373
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "inserted_time_stamp column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_9
    const/16 p2, 0xa

    .line 378
    :cond_e
    const/16 v3, 0xa

    if-ne p2, v3, :cond_11

    .line 380
    :try_start_f
    const-string v3, "ALTER TABLE session ADD COLUMN chat_type INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 382
    const-string v3, "UPDATE session SET chat_type = is_group_chat"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 384
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->mContext:Landroid/content/Context;

    const-string v4, "closed_group_chat"

    .line 385
    const/4 v5, 0x0

    invoke-static {v3, v5, v4, v5}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v3

    .line 386
    .local v3, "isClosedGroupChat":Z
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImPersister$DatabaseHelper;->mContext:Landroid/content/Context;

    const-string/jumbo v6, "rcs_phase_version"

    const-string v7, ""

    .line 387
    invoke-static {v4, v5, v6, v7}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getString(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 391
    .local v4, "rcsPhaseVersion":Ljava/lang/String;
    if-nez v3, :cond_f

    const-string v5, "RCS_TMB_PHASE2"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    const-string v5, "RCS_ATT_PHASE2"

    .line 392
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10

    .line 393
    :cond_f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "UPDATE session SET chat_type = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    .line 395
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " WHERE "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "is_group_chat"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = 1"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 393
    invoke-virtual {p1, v5}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_f
    .catch Landroid/database/SQLException; {:try_start_f .. :try_end_f} :catch_9

    .line 400
    .end local v3    # "isClosedGroupChat":Z
    .end local v4    # "rcsPhaseVersion":Ljava/lang/String;
    :cond_10
    goto :goto_a

    .line 398
    :catch_9
    move-exception v3

    .line 399
    .local v3, "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "chat_type column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_a
    const/16 p2, 0xb

    .line 403
    :cond_11
    const/16 v3, 0xb

    if-ne p2, v3, :cond_12

    .line 405
    :try_start_10
    const-string v3, "ALTER TABLE session ADD COLUMN subject_participant TEXT DEFAULT NULL;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 407
    const-string v3, "ALTER TABLE session ADD COLUMN subject_timestamp LONG;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 409
    const-string v3, "ALTER TABLE session ADD COLUMN icon_path TEXT DEFAULT NULL;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 411
    const-string v3, "ALTER TABLE session ADD COLUMN icon_participant TEXT DEFAULT NULL;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 413
    const-string v3, "ALTER TABLE session ADD COLUMN icon_timestamp LONG;"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_10
    .catch Landroid/database/SQLException; {:try_start_10 .. :try_end_10} :catch_a

    .line 419
    goto :goto_b

    .line 415
    :catch_a
    move-exception v3

    .line 416
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "subject_participant or subject_timestamp or icon_path or icon_participant or icon_timestamp column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 420
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_b
    const/16 p2, 0xc

    .line 423
    :cond_12
    const/16 v3, 0xc

    if-ne p2, v3, :cond_13

    .line 425
    :try_start_11
    const-string v3, "ALTER TABLE message ADD COLUMN flag_mask INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_11
    .catch Landroid/database/SQLException; {:try_start_11 .. :try_end_11} :catch_b

    .line 429
    goto :goto_c

    .line 427
    :catch_b
    move-exception v3

    .line 428
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string v5, "flag_mask column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_c
    const/16 p2, 0xd

    .line 433
    :cond_13
    const/16 v3, 0xd

    if-ne p2, v3, :cond_14

    .line 435
    :try_start_12
    const-string v3, "ALTER TABLE message ADD COLUMN revocation_status INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_12
    .catch Landroid/database/SQLException; {:try_start_12 .. :try_end_12} :catch_c

    .line 439
    goto :goto_d

    .line 437
    :catch_c
    move-exception v3

    .line 438
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "revocation_status column already exists"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_d
    const/16 p2, 0xe

    .line 442
    :cond_14
    const/16 v3, 0xe

    const-string v4, "ALTER TABLE session ADD COLUMN sim_imsi TEXT DEFAULT NULL"

    const-string/jumbo v5, "sim_imsi column already exists"

    if-ne p2, v3, :cond_15

    .line 444
    :try_start_13
    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_13
    .catch Landroid/database/SQLException; {:try_start_13 .. :try_end_13} :catch_d

    .line 448
    goto :goto_e

    .line 446
    :catch_d
    move-exception v3

    .line 447
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_e
    const/16 p2, 0xf

    .line 451
    :cond_15
    const/16 v3, 0xf

    if-ne p2, v3, :cond_16

    .line 453
    const/16 p2, 0x10

    .line 455
    :cond_16
    const/16 v3, 0x10

    const-string/jumbo v6, "suggestion column already exists"

    const-string v7, "ALTER TABLE message ADD COLUMN suggestion TEXT DEFAULT NULL"

    if-ne p2, v3, :cond_17

    .line 457
    :try_start_14
    invoke-virtual {p1, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_14
    .catch Landroid/database/SQLException; {:try_start_14 .. :try_end_14} :catch_e

    .line 461
    goto :goto_f

    .line 459
    :catch_e
    move-exception v3

    .line 460
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_f
    const/16 p2, 0x11

    .line 465
    :cond_17
    const/16 v3, 0x11

    if-ne p2, v3, :cond_18

    .line 467
    :try_start_15
    const-string v3, "ALTER TABLE message ADD COLUMN is_vm2txt_msg INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_15
    .catch Landroid/database/SQLException; {:try_start_15 .. :try_end_15} :catch_f

    .line 471
    goto :goto_10

    .line 469
    :catch_f
    move-exception v3

    .line 470
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    const-string v9, "is_vm2txt_msg column already exists"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 472
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_10
    const/16 p2, 0x12

    .line 475
    :cond_18
    const/16 v3, 0x12

    if-ne p2, v3, :cond_19

    .line 477
    :try_start_16
    const-string v3, "ALTER TABLE message ADD COLUMN file_disposition INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 479
    const-string v3, "ALTER TABLE message ADD COLUMN playing_length INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_16
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_16 .. :try_end_16} :catch_11
    .catch Landroid/database/SQLException; {:try_start_16 .. :try_end_16} :catch_10

    goto :goto_11

    .line 484
    :catch_10
    move-exception v3

    .line 485
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    const-string v9, "file_disposition column already exists"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12

    .line 481
    .end local v3    # "sqe":Landroid/database/SQLException;
    :catch_11
    move-exception v3

    .line 482
    .local v3, "sqle":Landroid/database/sqlite/SQLiteException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    const-string v9, "file_disposition or playing_length columns already exists"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    .end local v3    # "sqle":Landroid/database/sqlite/SQLiteException;
    :goto_11
    nop

    .line 487
    :goto_12
    const/16 p2, 0x13

    .line 490
    :cond_19
    const/16 v3, 0x13

    if-ne p2, v3, :cond_1a

    .line 492
    :try_start_17
    const-string v3, "ALTER TABLE imdnrecroute ADD COLUMN message_id INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_17
    .catch Landroid/database/SQLException; {:try_start_17 .. :try_end_17} :catch_12

    .line 496
    goto :goto_13

    .line 494
    :catch_12
    move-exception v3

    .line 495
    .local v3, "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_13
    :try_start_18
    const-string v3, "ALTER TABLE notification ADD COLUMN message_id INTEGER DEFAULT 0"

    invoke-virtual {p1, v3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_18
    .catch Landroid/database/SQLException; {:try_start_18 .. :try_end_18} :catch_13

    .line 502
    goto :goto_14

    .line 500
    :catch_13
    move-exception v3

    .line 501
    .restart local v3    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    .end local v3    # "sqe":Landroid/database/SQLException;
    :goto_14
    const/16 p2, 0x14

    .line 506
    :cond_1a
    const/16 v0, 0x14

    if-ne p2, v0, :cond_1b

    .line 508
    :try_start_19
    const-string v0, "ALTER TABLE message ADD COLUMN sim_imsi TEXT DEFAULT \'\'"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_19
    .catch Landroid/database/SQLException; {:try_start_19 .. :try_end_19} :catch_14

    .line 512
    goto :goto_15

    .line 510
    :catch_14
    move-exception v0

    .line 511
    .local v0, "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_15
    const/16 p2, 0x15

    .line 516
    :cond_1b
    const/16 v0, 0x15

    if-ne p2, v0, :cond_1c

    .line 518
    :try_start_1a
    const-string v0, "ALTER TABLE message ADD COLUMN messaging_tech INTEGER DEFAULT 0"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1a
    .catch Landroid/database/SQLException; {:try_start_1a .. :try_end_1a} :catch_15

    .line 522
    goto :goto_16

    .line 520
    :catch_15
    move-exception v0

    .line 521
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v8, "messaging_tech column already exists"

    invoke-static {v3, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_16
    const/16 p2, 0x16

    .line 526
    :cond_1c
    const/16 v0, 0x16

    if-ne p2, v0, :cond_1d

    .line 530
    :try_start_1b
    invoke-virtual {p1, v7}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1b
    .catch Landroid/database/SQLException; {:try_start_1b .. :try_end_1b} :catch_16

    .line 534
    goto :goto_17

    .line 532
    :catch_16
    move-exception v0

    .line 533
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_17
    :try_start_1c
    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1c
    .catch Landroid/database/SQLException; {:try_start_1c .. :try_end_1c} :catch_17

    .line 540
    goto :goto_18

    .line 538
    :catch_17
    move-exception v0

    .line 539
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 541
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_18
    const/16 p2, 0x17

    .line 544
    :cond_1d
    const/16 v0, 0x17

    if-ne p2, v0, :cond_1e

    .line 546
    :try_start_1d
    const-string v0, "ALTER TABLE session ADD COLUMN icon_uri TEXT DEFAULT NULL;"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1d
    .catch Landroid/database/SQLException; {:try_start_1d .. :try_end_1d} :catch_18

    .line 550
    goto :goto_19

    .line 548
    :catch_18
    move-exception v0

    .line 549
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "icon_uri column already exists"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 551
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_19
    const/16 p2, 0x18

    .line 554
    :cond_1e
    const/16 v0, 0x18

    if-ne p2, v0, :cond_1f

    .line 556
    :try_start_1e
    const-string v0, "ALTER TABLE session ADD COLUMN is_chatbot_role INTEGER DEFAULT 0;"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1e
    .catch Landroid/database/SQLException; {:try_start_1e .. :try_end_1e} :catch_19

    .line 560
    goto :goto_1a

    .line 558
    :catch_19
    move-exception v0

    .line 559
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "is_chatbot_role column already exists"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_1a
    const/16 p2, 0x19

    .line 564
    :cond_1f
    const/16 v0, 0x19

    if-ne p2, v0, :cond_20

    .line 566
    :try_start_1f
    const-string v0, "ALTER TABLE message ADD COLUMN maap_traffic_type TEXT DEFAULT NULL"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1f
    .catch Landroid/database/SQLException; {:try_start_1f .. :try_end_1f} :catch_1a

    .line 570
    goto :goto_1b

    .line 568
    :catch_1a
    move-exception v0

    .line 569
    .restart local v0    # "sqe":Landroid/database/SQLException;
    invoke-static {}, Lcom/sec/internal/ims/im/ImPersister;->access$000()Ljava/lang/String;

    move-result-object v3

    const-string v4, "maap_traffic_type column already exists"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 571
    .end local v0    # "sqe":Landroid/database/SQLException;
    :goto_1b
    const/16 p2, 0x1a

    .line 573
    :cond_20
    return-void
.end method
