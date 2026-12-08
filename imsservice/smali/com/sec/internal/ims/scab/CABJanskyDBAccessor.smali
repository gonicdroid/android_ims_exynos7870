.class public Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
.super Ljava/lang/Object;
.source "CABJanskyDBAccessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static mAccountID:Ljava/lang/Integer;

.field private static mDeviceUUID:Ljava/lang/String;


# instance fields
.field private mContext:Landroid/content/Context;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 44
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

    .line 23
    const-class v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    .line 25
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    .line 26
    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    .line 30
    return-void
.end method

.method private getLineID(Ljava/lang/String;)J
    .locals 11
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 432
    const-string v0, "_id"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getLineID for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v1

    .line 436
    .local v1, "client":Landroid/content/ContentProviderClient;
    if-nez v1, :cond_0

    .line 437
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ContentProviderClient is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
    const-wide/16 v2, -0x1

    return-wide v2

    .line 441
    :cond_0
    const-wide/16 v9, -0x1

    .line 442
    .local v9, "result":J
    :try_start_0
    sget-object v4, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "msisdn =?"

    const/4 v2, 0x1

    new-array v7, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v7, v2

    const/4 v8, 0x0

    move-object v3, v1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .local v2, "cr":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 444
    if-eqz v2, :cond_1

    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 445
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 446
    .end local v9    # "result":J
    .local v4, "result":J
    :try_start_2
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "line ID: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-wide v9, v4

    goto :goto_0

    .line 442
    :catchall_0
    move-exception v0

    move-wide v9, v4

    goto :goto_1

    .line 448
    .end local v4    # "result":J
    .restart local v9    # "result":J
    :cond_1
    :try_start_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "device _id query cursor is null or empty"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 450
    :goto_0
    if-eqz v2, :cond_2

    :try_start_4
    invoke-static {v3, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 453
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_2
    goto :goto_2

    .line 442
    .restart local v2    # "cr":Landroid/database/Cursor;
    :catchall_1
    move-exception v0

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "cr":Landroid/database/Cursor;
    .end local v9    # "result":J
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    :goto_1
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 450
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local v9    # "result":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_2
    move-exception v3

    if-eqz v2, :cond_3

    :try_start_6
    invoke-static {v0, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v9    # "result":J
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    :cond_3
    throw v3
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 453
    .end local v2    # "cr":Landroid/database/Cursor;
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v9    # "result":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_3
    move-exception v0

    goto :goto_3

    .line 450
    :catch_0
    move-exception v0

    .line 451
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_7
    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDeviceID() RemoteException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 453
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    .line 454
    nop

    .line 456
    return-wide v9

    .line 453
    :goto_3
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    throw v0
.end method

.method private getLocalDeviceAccountIdAndUUID()V
    .locals 10

    .line 181
    const-string v0, "account_id"

    const-string v1, "device_uid"

    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getLocalDeviceAccountIdAndUUID()"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    if-eqz v2, :cond_0

    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    if-eqz v2, :cond_0

    .line 183
    return-void

    .line 186
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v2

    .line 188
    .local v2, "client":Landroid/content/ContentProviderClient;
    if-nez v2, :cond_1

    .line 189
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "ContentProviderClient is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    return-void

    .line 193
    :cond_1
    :try_start_0
    sget-object v5, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "is_local =?"

    const-string v3, "1"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v4, v2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .local v3, "cr":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 197
    if-eqz v3, :cond_2

    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 198
    invoke-interface {v3, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v3, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    .line 199
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    goto :goto_0

    .line 201
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "device _id query cursor is null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 203
    :goto_0
    if-eqz v3, :cond_3

    :try_start_2
    invoke-static {v4, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 206
    .end local v3    # "cr":Landroid/database/Cursor;
    :cond_3
    goto :goto_1

    .line 193
    .restart local v3    # "cr":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local v3    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 203
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local v3    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v1

    if-eqz v3, :cond_4

    :try_start_4
    invoke-static {v0, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :cond_4
    throw v1
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 206
    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_2
    move-exception v0

    goto :goto_2

    .line 203
    :catch_0
    move-exception v0

    .line 204
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_5
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDeviceID() RemoteException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 206
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    .line 207
    nop

    .line 208
    return-void

    .line 206
    :goto_2
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    throw v0
.end method


# virtual methods
.method public getAccountEmail()Ljava/lang/String;
    .locals 11

    .line 49
    const-string v0, "email"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getAccountEmail()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 51
    const/4 v1, 0x0

    .line 52
    .local v1, "email":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Accounts;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v2

    .line 54
    .local v2, "client":Landroid/content/ContentProviderClient;
    if-eqz v2, :cond_4

    .line 55
    :try_start_0
    sget-object v5, Lcom/sec/vsim/contracts/NSDSContract$Accounts;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "is_active =?"

    const-string v3, "1"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v4, v2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .local v3, "cr":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 57
    if-eqz v3, :cond_1

    .line 58
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 59
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 60
    .end local v1    # "email":Ljava/lang/String;
    .local v0, "email":Ljava/lang/String;
    :try_start_2
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "email: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v1, v0

    goto :goto_0

    .line 55
    :catchall_0
    move-exception v1

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_1

    .line 62
    .end local v0    # "email":Ljava/lang/String;
    .restart local v1    # "email":Ljava/lang/String;
    :cond_0
    :try_start_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "query cursor is empty"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 65
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "query cursor is null"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 67
    :goto_0
    if-eqz v3, :cond_2

    :try_start_4
    invoke-static {v4, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 70
    .end local v3    # "cr":Landroid/database/Cursor;
    :cond_2
    goto :goto_2

    .line 55
    .restart local v3    # "cr":Landroid/database/Cursor;
    :catchall_1
    move-exception v0

    .end local v1    # "email":Ljava/lang/String;
    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local v3    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :goto_1
    :try_start_5
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 67
    .restart local v1    # "email":Ljava/lang/String;
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local v3    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_2
    move-exception v4

    if-eqz v3, :cond_3

    :try_start_6
    invoke-static {v0, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "email":Ljava/lang/String;
    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :cond_3
    throw v4
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 70
    .end local v3    # "cr":Landroid/database/Cursor;
    .restart local v1    # "email":Ljava/lang/String;
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_3
    move-exception v0

    goto :goto_3

    .line 67
    :catch_0
    move-exception v0

    .line 68
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_7
    sget-object v3, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getAccountEmail() RemoteException: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 70
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    .line 71
    nop

    .line 70
    goto :goto_4

    :goto_3
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    throw v0

    .line 73
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ContentProviderClient is null"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    :goto_4
    return-object v1
.end method

.method public getAssociatedMsisdns()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 113
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getAssociatedMsisdns"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    .local v0, "associatedIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 116
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "business"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v5, "type !=?"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 121
    .local v2, "cr":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 122
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 123
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 124
    .local v3, "msisdn":Ljava/lang/String;
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 125
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getAssociatedMsisdns() add "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    .end local v3    # "msisdn":Ljava/lang/String;
    goto :goto_0

    .line 116
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 128
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "query cursor is null"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :cond_1
    if-eqz v2, :cond_2

    const/4 v1, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 131
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_2
    return-object v0

    .line 116
    .end local v0    # "associatedIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :goto_1
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 130
    .restart local v0    # "associatedIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v3

    if-eqz v2, :cond_3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v3
.end method

.method public getBusinsessLines()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 135
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getBusinsessLines"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 137
    .local v0, "businessLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 138
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "business"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v5, "type =?"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 143
    .local v2, "cr":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 144
    :goto_0
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 145
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 146
    .local v3, "msisdn":Ljava/lang/String;
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getBusinsessLines() add "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    .end local v3    # "msisdn":Ljava/lang/String;
    goto :goto_0

    .line 138
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 150
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "query cursor is null"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    :cond_1
    if-eqz v2, :cond_2

    const/4 v1, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 153
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_2
    return-object v0

    .line 138
    .end local v0    # "businessLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :goto_1
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 152
    .restart local v0    # "businessLines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v3

    if-eqz v2, :cond_3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_3
    throw v3
.end method

.method public getIsDevicePrimary(J)Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .locals 10
    .param p1, "deviceId"    # J

    .line 248
    const-string v0, "is_primary"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getIsDevicePrimary()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    const-wide/16 v1, -0x1

    cmp-long v1, p1, v1

    if-nez v1, :cond_0

    .line 250
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getIsDevicePrimary() device id is null"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-object v0

    .line 254
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v1

    .line 256
    .local v1, "client":Landroid/content/ContentProviderClient;
    if-nez v1, :cond_1

    .line 257
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ContentProviderClient is null"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    return-object v0

    .line 261
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    .line 262
    .local v2, "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    :try_start_0
    sget-object v4, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "_id =?"

    const/4 v9, 0x1

    new-array v7, v9, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 264
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v3

    const/4 v8, 0x0

    .line 262
    move-object v3, v1

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .local v3, "setPrimary":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 266
    if-eqz v3, :cond_4

    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 267
    nop

    .line 268
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 267
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 269
    .local v0, "result":I
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "is device primary? "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    if-nez v0, :cond_2

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->SECONDARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    goto :goto_0

    :cond_2
    if-ne v0, v9, :cond_3

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->PRIMARY:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    goto :goto_0

    :cond_3
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;->UNKNOWN:Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;

    :goto_0
    move-object v0, v5

    .line 271
    .end local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .local v0, "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    move-object v2, v0

    goto :goto_1

    .line 272
    .end local v0    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .restart local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v5, "is_primary query cursor is null or empty"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 274
    :goto_1
    if-eqz v3, :cond_5

    :try_start_2
    invoke-static {v4, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 277
    .end local v3    # "setPrimary":Landroid/database/Cursor;
    :cond_5
    goto :goto_2

    .line 262
    .restart local v3    # "setPrimary":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .end local v3    # "setPrimary":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "deviceId":J
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 274
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .restart local v3    # "setPrimary":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "deviceId":J
    :catchall_1
    move-exception v4

    if-eqz v3, :cond_6

    :try_start_4
    invoke-static {v0, v3}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "deviceId":J
    :cond_6
    throw v4
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 277
    .end local v3    # "setPrimary":Landroid/database/Cursor;
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v2    # "role":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor$Role;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "deviceId":J
    :catchall_2
    move-exception v0

    goto :goto_3

    .line 274
    :catch_0
    move-exception v0

    .line 275
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_5
    sget-object v3, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getIsDevicePrimary() RemoteException: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 277
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    .line 278
    nop

    .line 280
    return-object v2

    .line 277
    :goto_3
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    throw v0
.end method

.method public getLocalDeviceID()J
    .locals 11

    .line 211
    const-string v0, "_id"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getLocalDeviceID()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    if-nez v1, :cond_1

    .line 213
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getLocalDeviceAccountIdAndUUID()V

    .line 214
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getDeviceID(): uuid is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", mAccountID: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    if-eqz v1, :cond_6

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 221
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v4, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v1

    .line 223
    .local v1, "client":Landroid/content/ContentProviderClient;
    if-nez v1, :cond_2

    .line 224
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ContentProviderClient is null"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return-wide v2

    .line 228
    :cond_2
    const-wide/16 v2, -0x1

    .line 229
    .local v2, "result":J
    :try_start_0
    sget-object v6, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "device_uid =? AND account_id =?"

    const/4 v4, 0x2

    new-array v9, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mDeviceUUID:Ljava/lang/String;

    aput-object v5, v9, v4

    const/4 v4, 0x1

    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mAccountID:Ljava/lang/Integer;

    .line 231
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v4

    const/4 v10, 0x0

    .line 229
    move-object v5, v1

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .local v4, "cr":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 232
    if-eqz v4, :cond_3

    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 233
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    move-wide v2, v6

    .line 234
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "device ID: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 236
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v6, "device _id query cursor is null or empty"

    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 238
    :goto_0
    if-eqz v4, :cond_4

    :try_start_2
    invoke-static {v5, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 241
    .end local v4    # "cr":Landroid/database/Cursor;
    :cond_4
    goto :goto_1

    .line 229
    .restart local v4    # "cr":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "result":J
    .end local v4    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 238
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v2    # "result":J
    .restart local v4    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v5

    if-eqz v4, :cond_5

    :try_start_4
    invoke-static {v0, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "result":J
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :cond_5
    throw v5
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 241
    .end local v4    # "cr":Landroid/database/Cursor;
    .restart local v1    # "client":Landroid/content/ContentProviderClient;
    .restart local v2    # "result":J
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_2
    move-exception v0

    goto :goto_2

    .line 238
    :catch_0
    move-exception v0

    .line 239
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_5
    sget-object v4, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getDeviceID() RemoteException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 241
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    .line 242
    nop

    .line 244
    return-wide v2

    .line 241
    :goto_2
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    throw v0

    .line 217
    .end local v1    # "client":Landroid/content/ContentProviderClient;
    .end local v2    # "result":J
    :cond_6
    :goto_3
    return-wide v2
.end method

.method public getNativeLine()Ljava/lang/String;
    .locals 8

    .line 79
    const/4 v0, 0x0

    .line 80
    .local v0, "msisdn":Ljava/lang/String;
    const-string v1, "msisdn"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v4

    .line 81
    .local v4, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    const-string v5, "1"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v6

    const-string v5, "is_native =?"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 86
    .local v2, "cr":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 87
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 88
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_0

    .line 81
    :catchall_0
    move-exception v1

    .end local v0    # "msisdn":Ljava/lang/String;
    .end local v2    # "cr":Landroid/database/Cursor;
    .end local v4    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 91
    .restart local v0    # "msisdn":Ljava/lang/String;
    .restart local v2    # "cr":Landroid/database/Cursor;
    .restart local v4    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 92
    .end local v2    # "cr":Landroid/database/Cursor;
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getNativeLine(): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    return-object v0
.end method

.method public getServiceInstanceToken(Ljava/lang/String;J)Ljava/lang/String;
    .locals 10
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "deviceId"    # J

    .line 97
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getServiceInstanceToken for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const/4 v0, 0x0

    .line 99
    .local v0, "sit":Ljava/lang/String;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getLineID(Ljava/lang/String;)J

    move-result-wide v1

    .line 100
    .local v1, "lineId":J
    const-string/jumbo v3, "service_instance_token"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v6

    .line 101
    .local v6, "projection":[Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {p2, p3, v1, v2}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildServicesUri(JJ)Landroid/net/Uri;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 103
    .local v4, "cr":Landroid/database/Cursor;
    if-eqz v4, :cond_0

    .line 104
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 105
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v4, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v3

    goto :goto_0

    .line 101
    :catchall_0
    move-exception v3

    .end local v0    # "sit":Ljava/lang/String;
    .end local v1    # "lineId":J
    .end local v4    # "cr":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    .end local p2    # "deviceId":J
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 108
    .restart local v0    # "sit":Ljava/lang/String;
    .restart local v1    # "lineId":J
    .restart local v4    # "cr":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    .restart local p2    # "deviceId":J
    :catchall_1
    move-exception v5

    invoke-static {v3, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    const/4 v3, 0x0

    invoke-static {v3, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 109
    .end local v4    # "cr":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public getWsgBaserUrl()Ljava/lang/String;
    .locals 9

    .line 33
    const-string v0, ""

    .line 34
    .local v0, "baseUrl":Ljava/lang/String;
    const-string/jumbo v1, "pvalue"

    const-string/jumbo v2, "pname"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v5

    .line 35
    .local v5, "projection":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/sec/vsim/contracts/NSDSContract$NsdsConfigs;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "WSG_URI"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v6, "pname =?"

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 38
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_0

    .line 39
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 40
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v2, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 41
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "baseUrl: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 35
    :catchall_0
    move-exception v1

    .end local v0    # "baseUrl":Ljava/lang/String;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    .restart local v0    # "baseUrl":Ljava/lang/String;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v2, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v2}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 45
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v0
.end method

.method public isLineCabReady(Ljava/lang/String;)Z
    .locals 11
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 399
    const-string v0, "cab_status"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isLineCabReady() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 401
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "null msisdn"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return v1

    .line 405
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v2

    .line 407
    .local v2, "client":Landroid/content/ContentProviderClient;
    if-nez v2, :cond_1

    .line 408
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ContentProviderClient is null"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 409
    return v1

    .line 412
    :cond_1
    const/4 v3, 0x0

    .line 413
    .local v3, "ready":Z
    :try_start_0
    sget-object v5, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "msisdn =?"

    const/4 v10, 0x1

    new-array v8, v10, [Ljava/lang/String;

    aput-object p1, v8, v1

    const/4 v9, 0x0

    move-object v4, v2

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .local v4, "cr":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 415
    if-eqz v4, :cond_3

    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 416
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 417
    .local v0, "result":I
    sget-object v6, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "line is ready for sync ? "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    if-ne v0, v10, :cond_2

    move v1, v10

    :cond_2
    move v0, v1

    .line 419
    .end local v3    # "ready":Z
    .local v0, "ready":Z
    move v3, v0

    goto :goto_0

    .line 420
    .end local v0    # "ready":Z
    .restart local v3    # "ready":Z
    :cond_3
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v1, "device _id query cursor is null or empty"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 422
    :goto_0
    if-eqz v4, :cond_4

    :try_start_2
    invoke-static {v5, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 425
    .end local v4    # "cr":Landroid/database/Cursor;
    :cond_4
    goto :goto_1

    .line 413
    .restart local v4    # "cr":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local v3    # "ready":Z
    .end local v4    # "cr":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 422
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local v3    # "ready":Z
    .restart local v4    # "cr":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v4, :cond_5

    :try_start_4
    invoke-static {v0, v4}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v2    # "client":Landroid/content/ContentProviderClient;
    .end local v3    # "ready":Z
    .end local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .end local p1    # "msisdn":Ljava/lang/String;
    :cond_5
    throw v1
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 425
    .end local v4    # "cr":Landroid/database/Cursor;
    .restart local v2    # "client":Landroid/content/ContentProviderClient;
    .restart local v3    # "ready":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;
    .restart local p1    # "msisdn":Ljava/lang/String;
    :catchall_2
    move-exception v0

    goto :goto_2

    .line 422
    :catch_0
    move-exception v0

    .line 423
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_5
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getDeviceID() RemoteException: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 425
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    .line 426
    nop

    .line 428
    return v3

    .line 425
    :goto_2
    invoke-virtual {v2}, Landroid/content/ContentProviderClient;->release()Z

    throw v0
.end method

.method public setIsPrimary(ZJ)Z
    .locals 9
    .param p1, "isPrimary"    # Z
    .param p2, "deviceId"    # J

    .line 284
    const-string v0, "is_primary"

    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setIsPrimary(): deviceId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ", primary: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-gtz v1, :cond_0

    .line 286
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setIsPrimary() device id is invalid:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    return v2

    .line 290
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v3, Lcom/sec/vsim/contracts/NSDSContract$Devices;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v3}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v1

    .line 292
    .local v1, "client":Landroid/content/ContentProviderClient;
    if-nez v1, :cond_1

    .line 293
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v3, "ContentProviderClient is null"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    return v2

    .line 297
    :cond_1
    const/4 v3, 0x0

    .line 299
    .local v3, "result":I
    const/4 v4, 0x1

    :try_start_0
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 300
    .local v5, "cv":Landroid/content/ContentValues;
    if-eqz p1, :cond_2

    move v6, v4

    goto :goto_0

    :cond_2
    move v6, v2

    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 301
    invoke-static {p2, p3}, Lcom/sec/vsim/contracts/NSDSContract$Devices;->buildSetPrimaryUri(J)Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v6

    .line 303
    if-eqz p1, :cond_3

    const-string v7, "1"

    goto :goto_1

    :cond_3
    const-string v7, "0"

    .line 302
    :goto_1
    invoke-virtual {v6, v0, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    .line 304
    .local v0, "uri":Landroid/net/Uri;
    const-string v6, "_id =?"

    new-array v7, v4, [Ljava/lang/String;

    .line 305
    invoke-static {p2, p3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v2

    .line 304
    invoke-virtual {v1, v0, v5, v6, v7}, Landroid/content/ContentProviderClient;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v6
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v3, v6

    .line 309
    .end local v0    # "uri":Landroid/net/Uri;
    .end local v5    # "cv":Landroid/content/ContentValues;
    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    .line 306
    :catch_0
    move-exception v0

    .line 307
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "setIsPrimary() RemoteException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_2
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    .line 310
    nop

    .line 312
    if-eqz v3, :cond_4

    move v2, v4

    :cond_4
    return v2

    .line 309
    :goto_3
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->release()Z

    throw v0
.end method

.method public setLineCABReady(Ljava/lang/String;I)V
    .locals 9
    .param p1, "msisdn"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 460
    sget-object v0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setLineCABReady: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object v0, p0, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v0

    .line 463
    .local v0, "client":Landroid/content/ContentProviderClient;
    if-nez v0, :cond_0

    .line 464
    sget-object v1, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    const-string v2, "ContentProviderClient is null"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    return-void

    .line 467
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->getLineID(Ljava/lang/String;)J

    move-result-wide v1

    .line 468
    .local v1, "lineId":J
    const/4 v3, 0x1

    if-ne p2, v3, :cond_1

    invoke-static {v1, v2}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildEnableCabUri(J)Landroid/net/Uri;

    move-result-object v4

    goto :goto_0

    :cond_1
    invoke-static {v1, v2}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildDisableCabUri(J)Landroid/net/Uri;

    move-result-object v4

    .line 471
    .local v4, "enableLine":Landroid/net/Uri;
    :goto_0
    :try_start_0
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 472
    .local v5, "cv":Landroid/content/ContentValues;
    const-string v6, "cab_status"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 473
    const-string v6, "msisdn =?"

    new-array v3, v3, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object p1, v3, v7

    invoke-virtual {v0, v4, v5, v6, v3}, Landroid/content/ContentProviderClient;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v3

    .line 474
    .local v3, "row":I
    sget-object v6, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "affected rows: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    nop

    .end local v3    # "row":I
    .end local v5    # "cv":Landroid/content/ContentValues;
    goto :goto_1

    :catchall_0
    move-exception v3

    goto :goto_2

    .line 475
    :catch_0
    move-exception v3

    .line 476
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_1
    sget-object v5, Lcom/sec/internal/ims/scab/CABJanskyDBAccessor;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDeviceID() RemoteException: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 478
    nop

    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    .line 479
    nop

    .line 480
    return-void

    .line 478
    :goto_2
    invoke-virtual {v0}, Landroid/content/ContentProviderClient;->release()Z

    throw v3
.end method
