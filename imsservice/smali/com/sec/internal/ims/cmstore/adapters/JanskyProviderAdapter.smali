.class public Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;
.super Ljava/lang/Object;
.source "JanskyProviderAdapter.java"


# static fields
.field public static final AUTHORITY_URI:Landroid/net/Uri;

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PROVIDER_NAME:Ljava/lang/String; = "com.samsung.nsds.provider"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mResolver:Landroid/content/ContentResolver;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 82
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

    .line 28
    const-class v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    .line 34
    const-string v0, "content://com.samsung.nsds.provider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->AUTHORITY_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mResolver:Landroid/content/ContentResolver;

    .line 40
    sget-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Create JanskyServiceTranslation."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mContext:Landroid/content/Context;

    .line 42
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mResolver:Landroid/content/ContentResolver;

    .line 43
    return-void
.end method


# virtual methods
.method public getActiveLines()Landroid/database/Cursor;
    .locals 7

    .line 87
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildActiveLinesWithServicveUri()Landroid/net/Uri;

    move-result-object v6

    .line 88
    .local v6, "uri":Landroid/net/Uri;
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mResolver:Landroid/content/ContentResolver;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public getNativeLine()Ljava/lang/String;
    .locals 14

    .line 92
    sget-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNativeLine"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    const-string v0, "1"

    .line 95
    .local v0, "isEnabled":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    .local v1, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildActiveLinesWithServicveUri()Landroid/net/Uri;

    move-result-object v8

    .line 97
    .local v8, "uri":Landroid/net/Uri;
    const-string v9, ""

    .line 98
    .local v9, "result":Ljava/lang/String;
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 99
    const-string/jumbo v10, "status = ?"

    .line 100
    .local v10, "selection":Ljava/lang/String;
    const-string v11, "1"

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v6

    .line 103
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v3, v8

    move-object v5, v10

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 105
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_2

    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 107
    :cond_0
    const-string v3, "msisdn"

    .line 108
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 107
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 109
    .local v3, "msisdn":Ljava/lang/String;
    const-string/jumbo v4, "service_instance_token"

    .line 110
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 109
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 111
    .local v4, "token":Ljava/lang/String;
    const-string v5, "is_native"

    .line 112
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 111
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 113
    .local v5, "isNative":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "msisdn "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v7, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    sget-object v7, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "token "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v7, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 116
    move-object v9, v3

    .line 117
    goto :goto_0

    .line 119
    .end local v3    # "msisdn":Ljava/lang/String;
    .end local v4    # "token":Ljava/lang/String;
    .end local v5    # "isNative":Ljava/lang/String;
    :cond_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    goto :goto_0

    .line 103
    :catchall_0
    move-exception v3

    .end local v0    # "isEnabled":Ljava/lang/String;
    .end local v1    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "uri":Landroid/net/Uri;
    .end local v9    # "result":Ljava/lang/String;
    .end local v10    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 121
    .restart local v0    # "isEnabled":Ljava/lang/String;
    .restart local v1    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "uri":Landroid/net/Uri;
    .restart local v9    # "result":Ljava/lang/String;
    .restart local v10    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 122
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_3
    return-object v9
.end method

.method public getSIT(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "line"    # Ljava/lang/String;

    .line 51
    sget-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSIT: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    if-nez p1, :cond_0

    .line 53
    const-string v0, ""

    return-object v0

    .line 56
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 57
    .local v0, "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildActiveLinesWithServicveUri()Landroid/net/Uri;

    move-result-object v7

    .line 58
    .local v7, "uri":Landroid/net/Uri;
    const-string v8, ""

    .line 59
    .local v8, "result":Ljava/lang/String;
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 60
    const-string/jumbo v9, "status = ?"

    .line 61
    .local v9, "selection":Ljava/lang/String;
    const-string v1, "1"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v5

    .line 64
    .local v5, "selectionArgs":[Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v6, 0x0

    move-object v2, v7

    move-object v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 66
    if-eqz v1, :cond_3

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 68
    :cond_1
    const-string v3, "msisdn"

    .line 69
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 68
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 70
    .local v3, "msisdn":Ljava/lang/String;
    const-string/jumbo v4, "service_instance_token"

    .line 71
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 70
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 73
    .local v4, "token":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "msisdn before: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 76
    sget-object v6, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "msisdn "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    sget-object v6, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "token "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    move-object v6, v4

    move-object v8, v6

    .line 80
    .end local v3    # "msisdn":Ljava/lang/String;
    .end local v4    # "token":Ljava/lang/String;
    :cond_2
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    goto :goto_0

    .line 64
    :catchall_0
    move-exception v2

    .end local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v5    # "selectionArgs":[Ljava/lang/String;
    .end local v7    # "uri":Landroid/net/Uri;
    .end local v8    # "result":Ljava/lang/String;
    .end local v9    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;
    .end local p1    # "line":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 82
    .restart local v0    # "lines":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local v5    # "selectionArgs":[Ljava/lang/String;
    .restart local v7    # "uri":Landroid/net/Uri;
    .restart local v8    # "result":Ljava/lang/String;
    .restart local v9    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;
    .restart local p1    # "line":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_3
    :goto_0
    if-eqz v1, :cond_4

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 83
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_4
    return-object v8
.end method

.method public onTokenExpired()V
    .locals 2

    .line 46
    sget-object v0, Lcom/sec/internal/ims/cmstore/adapters/JanskyProviderAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "onTokenExpired()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    return-void
.end method
