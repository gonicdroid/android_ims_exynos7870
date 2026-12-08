.class public Lcom/sec/internal/ims/scab/CABBufferDBPersister;
.super Ljava/lang/Object;
.source "CABBufferDBPersister.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;
    }
.end annotation


# static fields
.field private static final ADDRESS_TABLE:Ljava/lang/String; = "addresses"

.field private static final BUSINESS_CONTACT_REQUEST_TABLE:Ljava/lang/String; = "bsrequests"

.field private static final BUSINESS_CONTACT_TABLE:Ljava/lang/String; = "bscontacts"

.field private static final CONFIG_TABLE:Ljava/lang/String; = "config"

.field private static final CONSUMER_CONTACT_REQUEST_TABLE:Ljava/lang/String; = "crcrequests"

.field private static final CONSUMER_CONTACT_TABLE:Ljava/lang/String; = "crcontacts"

.field private static final CREATE_CAB_ADDRESS_TABLE:Ljava/lang/String; = "CREATE TABLE addresses(_id INTEGER PRIMARY KEY,contact_id INTEGER REFERENCES contacts(_id) NOT NULL,type TEXT,label TEXT,preference INTEGER DEFAULT 1,formatted_address TEXT,country TEXT,state TEXT,city TEXT,street TEXT,postcode TEXT)"

.field private static final CREATE_CAB_BUSINESS_CONTACT_REQUEST_TABLE:Ljava/lang/String; = "CREATE TABLE bsrequests(_id INTEGER PRIMARY KEY,request_id INTEGER,msisdn TEXT NOT NULL,sync_action INTEGER DEFAULT 0,complete INTEGER DEFAULT 0,xdm_action INTEGER,impu TEXT NOT NULL,xdm_position INTEGER,xdm_contact_id TEXT,file_name TEXT)"

.field private static final CREATE_CAB_BUSINESS_CONTACT_TABLE:Ljava/lang/String; = "CREATE TABLE bscontacts(_id INTEGER PRIMARY KEY,xdm_contact_id TEXT,notify_id INTEGER REFERENCES bsrequests(_id) NOT NULL,msisdn TEXT,sync_action INTEGER DEFAULT 0,sync_complete INTEGER DEFAULT 0,display_name TEXT,family_name TEXT,given_name TEXT,middle_name TEXT,prefix TEXT,suffix TEXT)"

.field private static final CREATE_CAB_CONFIG_TABLE:Ljava/lang/String; = "CREATE TABLE config(_id INTEGER PRIMARY KEY,enabled INTEGER DEFAULT 0)"

.field private static final CREATE_CAB_CONSUMER_CONTACT_REQUEST_TABLE:Ljava/lang/String; = "CREATE TABLE crcrequests(_id INTEGER PRIMARY KEY,request_id INTEGER,client_uid TEXT,sync_action INTEGER DEFAULT 0,low_contact_id INTEGER,high_contact_id INTEGER,complete INTEGER DEFAULT 0)"

.field private static final CREATE_CAB_CONSUMER_CONTACT_TABLE:Ljava/lang/String; = "CREATE TABLE crcontacts(_id INTEGER PRIMARY KEY,raw_contact_id INTEGER,request_id INTEGER REFERENCES crcrequests(_id) NOT NULL,sync_action INTEGER DEFAULT 0,sync_complete INTEGER DEFAULT 0)"

.field private static final CREATE_CAB_EMAIL_TABLE:Ljava/lang/String; = "CREATE TABLE emails(_id INTEGER PRIMARY KEY,contact_id INTEGER REFERENCES contacts(_id) NOT NULL,address TEXT,type TEXT,label TEXT,preference INTEGER DEFAULT 1)"

.field private static final CREATE_CAB_ORGAN_TABLE:Ljava/lang/String; = "CREATE TABLE organizations(_id INTEGER PRIMARY KEY,contact_id INTEGER REFERENCES contacts(_id) NOT NULL,display_name TEXT,entity TEXT,unit TEXT,role TEXT)"

.field private static final CREATE_CAB_PHONE_TABLE:Ljava/lang/String; = "CREATE TABLE phones(_id INTEGER PRIMARY KEY,contact_id INTEGER REFERENCES contacts(_id) NOT NULL,number TEXT,type TEXT,label TEXT,preference INTEGER DEFAULT 1)"

.field private static final DATABASE_NAME:Ljava/lang/String; = "buffered_address_book.db"

.field private static final DATABASE_VERSION:I = 0x1

.field private static final EMAIL_TABLE:Ljava/lang/String; = "emails"

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final ORGAN_TABLE:Ljava/lang/String; = "organizations"

.field private static final PHONE_TABLE:Ljava/lang/String; = "phones"

.field private static mInstance:Lcom/sec/internal/ims/scab/CABBufferDBPersister;


# instance fields
.field public final mContext:Landroid/content/Context;

.field private final mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

.field private mMapUriTableName:Landroid/util/SparseArray;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UseSparseArrays"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 28
    const-class v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    .line 41
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mInstance:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    .line 46
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onCreate()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mContext:Landroid/content/Context;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/4 v1, 0x0

    const-string v2, "config"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 50
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x15

    const-string v2, "crcrequests"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 52
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0xb

    const-string v2, "bsrequests"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x14

    const-string v2, "crcontacts"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0xa

    const-string v2, "bscontacts"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 56
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x64

    const-string v2, "emails"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 57
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x6e

    const-string/jumbo v2, "phones"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 58
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x78

    const-string v2, "addresses"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 59
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    const/16 v1, 0x82

    const-string/jumbo v2, "organizations"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 60
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 27
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method private deleteTable(ILjava/lang/String;[Ljava/lang/String;)I
    .locals 7
    .param p1, "table"    # I
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 361
    const/4 v0, 0x0

    .line 362
    .local v0, "rowsDeleted":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 363
    .local v1, "tableName":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "deleteTable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 370
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 371
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 373
    :try_start_1
    invoke-virtual {v2, v1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    move v0, v3

    .line 374
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 378
    nop

    :goto_0
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 379
    goto :goto_1

    .line 378
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 375
    :catch_0
    move-exception v3

    .line 376
    .local v3, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while deleting table "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 378
    nop

    .end local v3    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 381
    :goto_1
    return v0

    .line 378
    :goto_2
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v3

    .line 367
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v2

    .line 368
    .local v2, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQLiteDiskIOException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    const/4 v3, 0x0

    return v3
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/scab/CABBufferDBPersister;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;

    const-class v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    monitor-enter v0

    .line 63
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mInstance:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    if-nez v1, :cond_0

    .line 64
    new-instance v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mInstance:Lcom/sec/internal/ims/scab/CABBufferDBPersister;

    .line 66
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mInstance:Lcom/sec/internal/ims/scab/CABBufferDBPersister;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 62
    .end local p0    # "context":Landroid/content/Context;
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private insertTable(ILandroid/content/ContentValues;)J
    .locals 8
    .param p1, "table"    # I
    .param p2, "cv"    # Landroid/content/ContentValues;

    .line 421
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 422
    .local v0, "tableName":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "insertTable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    const-wide/16 v1, 0x0

    .line 426
    .local v1, "row":J
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 430
    .local v3, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 434
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 436
    const/4 v4, 0x0

    :try_start_1
    invoke-virtual {v3, v0, v4, p2}, Landroid/database/sqlite/SQLiteDatabase;->insertOrThrow(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v4

    move-wide v1, v4

    .line 437
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 441
    nop

    :goto_0
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 442
    goto :goto_1

    .line 441
    :catchall_0
    move-exception v4

    goto :goto_2

    .line 438
    :catch_0
    move-exception v4

    .line 439
    .local v4, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v5, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SQL exception while inserting "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 441
    nop

    .end local v4    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 443
    :goto_1
    return-wide v1

    .line 441
    :goto_2
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v4

    .line 427
    .end local v3    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v3

    .line 428
    .local v3, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQLiteDiskIOException : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 429
    const-wide/16 v4, 0x0

    return-wide v4
.end method

.method private queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "table"    # I
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 208
    const/4 v0, 0x0

    .line 209
    .local v0, "cursor":Landroid/database/Cursor;
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 210
    .local v1, "tableName":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "queryTable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 217
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 218
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 220
    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v9, p5

    :try_start_1
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    move-object v0, v3

    .line 222
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    nop

    :goto_0
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 227
    goto :goto_1

    .line 226
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 223
    :catch_0
    move-exception v3

    .line 224
    .local v3, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while querying table "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 226
    nop

    .end local v3    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 228
    :goto_1
    return-object v0

    .line 226
    :goto_2
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v3

    .line 214
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v2

    .line 215
    .local v2, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQLiteDiskIOException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    const/4 v3, 0x0

    return-object v3
.end method

.method private updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 7
    .param p1, "table"    # I
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "selection"    # Ljava/lang/String;
    .param p4, "selectionArgs"    # [Ljava/lang/String;

    .line 286
    const/4 v0, 0x0

    .line 287
    .local v0, "rowsUpdated":I
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mMapUriTableName:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 288
    .local v1, "tableName":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateTable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 295
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 296
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 298
    :try_start_1
    invoke-virtual {v2, v1, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    move v0, v3

    .line 299
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 303
    nop

    :goto_0
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 304
    goto :goto_1

    .line 303
    :catchall_0
    move-exception v3

    goto :goto_2

    .line 300
    :catch_0
    move-exception v3

    .line 301
    .local v3, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v4, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SQL exception while updating "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 303
    nop

    .end local v3    # "e":Landroid/database/SQLException;
    goto :goto_0

    .line 305
    :goto_1
    return v0

    .line 303
    :goto_2
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v3

    .line 292
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v2

    .line 293
    .local v2, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v3, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SQLiteDiskIOException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    const/4 v3, 0x0

    return v3
.end method


# virtual methods
.method public cleanAllBufferDB()V
    .locals 5

    .line 604
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "cleanAllBufferDB"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 611
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 612
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 615
    :try_start_1
    const-string v1, "delete from emails"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 616
    const-string v1, "delete from phones"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 617
    const-string v1, "delete from addresses"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 618
    const-string v1, "delete from organizations"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 619
    const-string v1, "delete from bscontacts"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 620
    const-string v1, "delete from crcontacts"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 621
    const-string v1, "delete from bsrequests"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 622
    const-string v1, "delete from crcrequests"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 623
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 627
    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    .line 624
    :catch_0
    move-exception v1

    .line 625
    .local v1, "e":Landroid/database/SQLException;
    :try_start_2
    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SQL exception while deleting tables "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 627
    nop

    .end local v1    # "e":Landroid/database/SQLException;
    :goto_0
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 628
    nop

    .line 629
    return-void

    .line 627
    :goto_1
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v1

    .line 608
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_1
    move-exception v0

    .line 609
    .local v0, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    sget-object v1, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SQLiteDiskIOException : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    return-void
.end method

.method public deleteBusinessContactEmails(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 407
    const/16 v0, 0x64

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    .line 408
    return-void
.end method

.method public deleteBusinessContactPhones(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 411
    const/16 v0, 0x6e

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    .line 412
    return-void
.end method

.method public deleteBusinessContactRequests(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 399
    const/16 v0, 0xb

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    .line 400
    return-void
.end method

.method public deleteBusinessContacts(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 403
    const/16 v0, 0xa

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    .line 404
    return-void
.end method

.method public deleteConsumerContactRequests(Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 385
    const/16 v0, 0x15

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public deleteConsumerContacts(Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "selection"    # Ljava/lang/String;
    .param p2, "selectionArgs"    # [Ljava/lang/String;

    .line 389
    const/16 v0, 0x14

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public deleteConsumerContactsByRowId(J)V
    .locals 3
    .param p1, "rowId"    # J

    .line 393
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 395
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 393
    const/16 v1, 0x14

    const-string v2, "_id =?"

    invoke-direct {p0, v1, v2, v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->deleteTable(ILjava/lang/String;[Ljava/lang/String;)I

    .line 396
    return-void
.end method

.method public insertAddresses(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 471
    const/16 v0, 0x78

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 472
    return-void
.end method

.method public insertBusinessContactRequest(Landroid/content/ContentValues;)J
    .locals 2
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 455
    const/16 v0, 0xb

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public insertBusinessContacts(Landroid/content/ContentValues;)J
    .locals 2
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 459
    const/16 v0, 0xa

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public insertConsumerContactRequests(Landroid/content/ContentValues;)J
    .locals 2
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 447
    const/16 v0, 0x15

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    move-result-wide v0

    return-wide v0
.end method

.method public insertConsumerContacts(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 451
    const/16 v0, 0x14

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 452
    return-void
.end method

.method public insertEmails(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 463
    const/16 v0, 0x64

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 464
    return-void
.end method

.method public insertOrgans(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 475
    const/16 v0, 0x82

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 476
    return-void
.end method

.method public insertPhones(Landroid/content/ContentValues;)V
    .locals 1
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 467
    const/16 v0, 0x6e

    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 468
    return-void
.end method

.method public load()V
    .locals 2

    .line 70
    sget-object v0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->LOG_TAG:Ljava/lang/String;

    const-string v1, "load"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v0}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 72
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 73
    return-void
.end method

.method public queryBusinessContactAddresses([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 274
    const/16 v1, 0x78

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBusinessContactAddressesByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "notifyRowId"    # Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "projection"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 574
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 576
    .local v0, "queryBuilder":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v1, "bscontacts as contacts  INNER JOIN addresses as addresses  ON contacts._id=addresses.contact_id"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 581
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 582
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    .line 583
    .local v9, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    move-object v2, v9

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    move-object v8, p5

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method public queryBusinessContactAddressesWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "contactIdInUri"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "order"    # Ljava/lang/String;

    .line 527
    const-string v0, "contact_id =?"

    .line 528
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 529
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p2, v0, v1, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactAddresses([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryBusinessContactEmails([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 262
    const/16 v1, 0x64

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBusinessContactEmailsByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "notifyRowId"    # Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "projection"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 542
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 544
    .local v0, "queryBuilder":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v1, "bscontacts as contacts  INNER JOIN emails as emails  ON contacts._id=emails.contact_id"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 549
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 550
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    .line 551
    .local v9, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    move-object v2, v9

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    move-object v8, p5

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method public queryBusinessContactEmailsWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "contactIdInUri"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "order"    # Ljava/lang/String;

    .line 513
    const-string v0, "contact_id =?"

    .line 514
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 515
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p2, v0, v1, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactEmails([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryBusinessContactOrgans([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 280
    const/16 v1, 0x82

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBusinessContactOrgansByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "notifyRowId"    # Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "projection"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 590
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 592
    .local v0, "queryBuilder":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v1, "bscontacts as contacts  INNER JOIN organizations as organs  ON contacts._id=organs.contact_id"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 597
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 598
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    .line 599
    .local v9, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    move-object v2, v9

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    move-object v8, p5

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method public queryBusinessContactOrgansWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "contactIdInUri"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "order"    # Ljava/lang/String;

    .line 534
    const-string v0, "contact_id =?"

    .line 535
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 536
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p2, v0, v1, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactOrgans([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryBusinessContactPhones([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 268
    const/16 v1, 0x6e

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBusinessContactPhonesByNotify(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "notifyRowId"    # Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "projection"    # [Ljava/lang/String;
    .param p5, "sortOrder"    # Ljava/lang/String;

    .line 558
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 560
    .local v0, "queryBuilder":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v1, "bscontacts as contacts  INNER JOIN phones as phones  ON contacts._id=phones.contact_id"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 565
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notify_id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    .line 566
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->mDatabaseHelper:Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;

    invoke-virtual {v1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v9

    .line 567
    .local v9, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v0

    move-object v2, v9

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    move-object v8, p5

    invoke-virtual/range {v1 .. v8}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method public queryBusinessContactPhonesWithContactId(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 3
    .param p1, "contactIdInUri"    # Ljava/lang/String;
    .param p2, "projection"    # [Ljava/lang/String;
    .param p3, "order"    # Ljava/lang/String;

    .line 520
    const-string v0, "contact_id =?"

    .line 521
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 522
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p2, v0, v1, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryBusinessContactPhones([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryBusinessContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 250
    const/16 v1, 0xb

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryBusinessContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 256
    const/16 v1, 0xa

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryCabStatus([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 233
    const/4 v1, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryConsumerAddPendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "order"    # Ljava/lang/String;

    .line 479
    const-string/jumbo v0, "sync_complete =? AND sync_action =?"

    .line 481
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->ADD:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 482
    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 483
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryConsumerContactRequests([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 244
    const/16 v1, 0x15

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 238
    const/16 v1, 0x14

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryTable(I[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryConsumerDeletePendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "order"    # Ljava/lang/String;

    .line 487
    const-string/jumbo v0, "sync_complete =? AND sync_action =?"

    .line 489
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->DELETE:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 490
    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 491
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public queryConsumerUpdatePendingContacts([Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 4
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "order"    # Ljava/lang/String;

    .line 495
    const-string/jumbo v0, "sync_complete =? AND sync_action =?"

    .line 497
    .local v0, "select":Ljava/lang/String;
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    sget-object v2, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->MODIFY:Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;

    .line 498
    invoke-virtual {v2}, Lcom/sec/internal/ims/scab/CABBufferDBAccessor$Action;->value()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 499
    .local v1, "selectionArgs":[Ljava/lang/String;
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->queryConsumerContacts([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    return-object v2
.end method

.method public updateBusinessContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 330
    const/16 v0, 0xb

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public updateBusinessContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 336
    const/16 v0, 0xa

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public updateCabStatus(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 309
    const/4 v0, 0x0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v1

    .line 310
    .local v1, "rowsUpdated":I
    if-nez v1, :cond_0

    .line 311
    invoke-direct {p0, v0, p1}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->insertTable(ILandroid/content/ContentValues;)J

    .line 312
    const/4 v1, 0x1

    .line 314
    :cond_0
    return v1
.end method

.method public updateConsumerContactRequest(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 319
    const/16 v0, 0x15

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public updateConsumerContacts(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;

    .line 325
    const/16 v0, 0x14

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/sec/internal/ims/scab/CABBufferDBPersister;->updateTable(ILandroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method
