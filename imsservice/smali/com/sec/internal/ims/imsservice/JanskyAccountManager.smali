.class public Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
.super Ljava/lang/Object;
.source "JanskyAccountManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;,
        Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyEventListener;,
        Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    }
.end annotation


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "JanskyAccountManager"


# instance fields
.field mAccount:Ljava/lang/String;

.field mContext:Landroid/content/Context;

.field mDomain:Ljava/lang/String;

.field mIsNsdsServiceEnabled:Z

.field private final mJanskyEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

.field mJanskyIntentReceiver:Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;

.field mLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;",
            ">;"
        }
    .end annotation
.end field

.field mNativeLine:Lcom/sec/ims/util/ImsUri;

.field mToken:Ljava/lang/String;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 160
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

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    .line 43
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mAccount:Ljava/lang/String;

    .line 44
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mToken:Ljava/lang/String;

    .line 45
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    .line 46
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mDomain:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    .line 48
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mIsNsdsServiceEnabled:Z

    .line 50
    new-instance v1, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;

    invoke-direct {v1, p0, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;-><init>(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;Lcom/sec/internal/ims/imsservice/JanskyAccountManager$1;)V

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyIntentReceiver:Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;

    .line 51
    new-instance v0, Lcom/sec/internal/ims/util/RegistrantList;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/RegistrantList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    .line 66
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    .line 68
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 69
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGIN_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 70
    const-string v1, "com.samsung.nsds.action.ACCOUNT_LOGOUT_COMPLETED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 71
    const-string v1, "com.samsung.nsds.action.LINE_ACTIVATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 72
    const-string v1, "com.samsung.nsds.action.LINE_DEACTIVATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 73
    const-string v1, "com.samsung.nsds.action.ALL_LINE_STATUS_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 75
    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyIntentReceiver:Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyIntentReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 76
    return-void
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/imsservice/JanskyAccountManager;)Lcom/sec/internal/ims/util/RegistrantList;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/imsservice/JanskyAccountManager;

    .line 38
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    return-object v0
.end method

.method private getJanskyAccount()Ljava/lang/String;
    .locals 7

    .line 201
    sget-object v6, Lcom/sec/vsim/contracts/NSDSContract$Accounts;->CONTENT_URI:Landroid/net/Uri;

    .line 203
    .local v6, "uri":Landroid/net/Uri;
    const-string v0, "1"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    .line 206
    .local v4, "args":[Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x0

    const-string v3, "is_active = ?"

    const/4 v5, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 208
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->isDeviceReadyForLogin()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "JanskyAccountManager"

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 209
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 211
    const-string v1, "account_id"

    .line 212
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 211
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mAccount:Ljava/lang/String;

    .line 213
    const-string v1, "access_token"

    .line 214
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    .line 213
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mToken:Ljava/lang/String;

    .line 216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getJanskyAccount: account="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mAccount:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " token="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mToken:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 218
    :cond_0
    const-string v1, "getJanskyAccount: no active account found."

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mAccount:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 221
    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v3, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 223
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mAccount:Ljava/lang/String;

    return-object v0

    .line 206
    .restart local v0    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v4    # "args":[Ljava/lang/String;
    .end local v6    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 221
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v4    # "args":[Ljava/lang/String;
    .restart local v6    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v2
.end method

.method private getNetworkName(I)Ljava/lang/String;
    .locals 1
    .param p1, "network"    # I

    .line 180
    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/16 v0, 0xd

    if-eq p1, v0, :cond_1

    const/16 v0, 0x12

    if-eq p1, v0, :cond_0

    const/16 v0, 0xf

    if-eq p1, v0, :cond_2

    const/16 v0, 0x10

    if-eq p1, v0, :cond_3

    packed-switch p1, :pswitch_data_0

    .line 196
    const/4 v0, 0x0

    return-object v0

    .line 194
    :cond_0
    const-string v0, "WLAN"

    return-object v0

    .line 192
    :cond_1
    const-string v0, "LTE"

    return-object v0

    .line 190
    :cond_2
    :pswitch_0
    const-string v0, "3G"

    return-object v0

    .line 184
    :cond_3
    const-string v0, "2G"

    return-object v0

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private getUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;
    .locals 2
    .param p1, "msisdn"    # Ljava/lang/String;

    .line 89
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sip:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mDomain:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    return-object v0
.end method

.method private isDeviceReadyForLogin()Z
    .locals 8

    .line 286
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Devices;->buildOwnDeviceReadyStatusUri()Landroid/net/Uri;

    move-result-object v6

    .line 288
    .local v6, "uri":Landroid/net/Uri;
    const/4 v7, 0x0

    .line 290
    .local v7, "isReady":Z
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 292
    .local v0, "cursor":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 293
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 295
    const-string/jumbo v1, "true"

    const-string/jumbo v2, "ready_status"

    .line 296
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 295
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v7, v1

    goto :goto_0

    .line 290
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v6    # "uri":Landroid/net/Uri;
    .end local v7    # "isReady":Z
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 298
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "uri":Landroid/net/Uri;
    .restart local v7    # "isReady":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 300
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isDeviceReadyForLogin: ready status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JanskyAccountManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    return v7
.end method

.method private retrieveJanskyLines()V
    .locals 10

    .line 250
    const-string v0, "JanskyAccountManager"

    const-string/jumbo v1, "retrieveJanskyAccount:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 252
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildActiveLinesWithServicveUri()Landroid/net/Uri;

    move-result-object v1

    .line 253
    .local v1, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 254
    const-string/jumbo v8, "status = ?"

    .line 255
    .local v8, "selection":Ljava/lang/String;
    const-string v9, "1"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v6

    .line 258
    .local v6, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v3, v1

    move-object v5, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 260
    .local v2, "cursor":Landroid/database/Cursor;
    if-eqz v2, :cond_1

    .line 261
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "retrieveJanskyAccount: found "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " counts."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 264
    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_1

    .line 265
    new-instance v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;

    invoke-direct {v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;-><init>()V

    .line 267
    .local v0, "line":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    const-string v3, "_id"

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->id:J

    .line 268
    const-string v3, "msisdn"

    .line 269
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 268
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->msisdn:Ljava/lang/String;

    .line 270
    const-string/jumbo v3, "service_instance_token"

    .line 271
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 270
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->token:Ljava/lang/String;

    .line 272
    const-string v3, "is_native"

    .line 273
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 272
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->isNative:Z

    .line 275
    iget-boolean v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->isNative:Z

    if-eqz v3, :cond_0

    .line 276
    iget-object v3, v0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->msisdn:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    iput-object v3, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    .line 278
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    nop

    .end local v0    # "line":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    goto :goto_0

    .line 258
    :catchall_0
    move-exception v0

    .end local v1    # "uri":Landroid/net/Uri;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v6    # "selectionArgs":[Ljava/lang/String;
    .end local v8    # "selection":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 282
    .restart local v1    # "uri":Landroid/net/Uri;
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "selectionArgs":[Ljava/lang/String;
    .restart local v8    # "selection":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :catchall_1
    move-exception v3

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_1
    if-eqz v2, :cond_2

    const/4 v0, 0x0

    invoke-static {v0, v2}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 283
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-void
.end method


# virtual methods
.method public getJanskyUri(Ljava/lang/String;Z)Ljava/util/List;
    .locals 6
    .param p1, "domain"    # Ljava/lang/String;
    .param p2, "cdpn"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getJanskyUri: cdpn "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JanskyAccountManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getJanskyAccount()Ljava/lang/String;

    move-result-object v0

    .line 99
    .local v0, "account":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 100
    const-string v2, "getJanskyUri: No active account."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    .line 102
    return-object v1

    .line 105
    :cond_0
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mDomain:Ljava/lang/String;

    .line 107
    invoke-direct {p0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->retrieveJanskyLines()V

    .line 109
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 110
    .local v1, "uris":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;

    .line 111
    .local v3, "line":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 113
    .local v4, "builder":Ljava/lang/StringBuilder;
    iget-object v5, v3, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->msisdn:Ljava/lang/String;

    invoke-direct {p0, v5}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getUri(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ";native="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 114
    if-eqz p2, :cond_1

    iget-boolean v5, v3, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->isNative:Z

    if-nez v5, :cond_1

    .line 115
    const-string v5, ";+cdpn"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :cond_1
    const-string v5, ";[CONTACT_FEATURE_TAGS];token="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->token:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    .end local v3    # "line":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    .end local v4    # "builder":Ljava/lang/StringBuilder;
    goto :goto_0

    .line 122
    :cond_2
    return-object v1
.end method

.method public getNativeLine()Lcom/sec/ims/util/ImsUri;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mNativeLine:Lcom/sec/ims/util/ImsUri;

    return-object v0
.end method

.method public getNativeMsisdn()Ljava/lang/String;
    .locals 8

    .line 164
    const-string v6, "account_id = 0 AND is_native = ?"

    .line 165
    .local v6, "selection":Ljava/lang/String;
    const-string v0, "1"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    .line 166
    .local v4, "selectionArgs":[Ljava/lang/String;
    const-string v0, "msisdn"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v2

    .line 168
    .local v2, "projection":[Ljava/lang/String;
    const/4 v7, 0x0

    .line 169
    .local v7, "nativeMsisdn":Ljava/lang/String;
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/sec/vsim/contracts/NSDSContract$Lines;->CONTENT_URI:Landroid/net/Uri;

    const/4 v5, 0x0

    move-object v3, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 171
    .local v0, "cursor":Landroid/database/Cursor;
    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 172
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v7, v1

    goto :goto_0

    .line 169
    :catchall_0
    move-exception v1

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v2    # "projection":[Ljava/lang/String;
    .end local v4    # "selectionArgs":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v7    # "nativeMsisdn":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 174
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v2    # "projection":[Ljava/lang/String;
    .restart local v4    # "selectionArgs":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v7    # "nativeMsisdn":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :catchall_1
    move-exception v3

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 176
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v7
.end method

.method public getTrn(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 12
    .param p1, "srcMsisdn"    # Ljava/lang/String;
    .param p2, "dstMsisdn"    # Ljava/lang/String;
    .param p3, "network"    # I

    .line 126
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JanskyAccountManager"

    if-eqz v0, :cond_0

    .line 127
    const-string v0, "getTRN(): mLines empty!"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    return-object v1

    .line 132
    :cond_0
    const/4 v0, 0x0

    .line 133
    .local v0, "lineId":Ljava/lang/Long;
    iget-object v3, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mLines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;

    .line 134
    .local v4, "l":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    iget-object v5, v4, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->msisdn:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 135
    iget-wide v5, v4, Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;->id:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 136
    goto :goto_1

    .line 138
    .end local v4    # "l":Lcom/sec/internal/ims/imsservice/JanskyAccountManager$JanskyLine;
    :cond_1
    goto :goto_0

    .line 140
    :cond_2
    :goto_1
    if-nez v0, :cond_3

    .line 141
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getTRN(): line ID for srcMsisdn "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " not found!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    return-object v1

    .line 145
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-direct {p0, p3}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->getNetworkName(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, p2, v5}, Lcom/sec/vsim/contracts/NSDSContract$Lines;->buildGetTrnUri(JLjava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 147
    .local v3, "uri":Landroid/net/Uri;
    iget-object v4, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v7, v3

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 148
    .local v4, "cursor":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 149
    .local v5, "trn":Ljava/lang/String;
    if-eqz v4, :cond_5

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-lez v6, :cond_5

    .line 150
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    .line 151
    const-string/jumbo v2, "trn"

    .line 152
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v4, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 151
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    .line 153
    .local v2, "tu":Lcom/sec/ims/util/ImsUri;
    if-eqz v2, :cond_4

    .line 154
    invoke-virtual {v2}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 156
    .end local v2    # "tu":Lcom/sec/ims/util/ImsUri;
    :cond_4
    goto :goto_2

    .line 147
    .end local v5    # "trn":Ljava/lang/String;
    :catchall_0
    move-exception v1

    goto :goto_3

    .line 157
    .restart local v5    # "trn":Ljava/lang/String;
    :cond_5
    const-string v6, "getTRN(): TRN not found!"

    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    :goto_2
    nop

    .line 160
    if-eqz v4, :cond_6

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 159
    :cond_6
    return-object v5

    .line 147
    .end local v0    # "lineId":Ljava/lang/Long;
    .end local v3    # "uri":Landroid/net/Uri;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v5    # "trn":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    .end local p1    # "srcMsisdn":Ljava/lang/String;
    .end local p2    # "dstMsisdn":Ljava/lang/String;
    .end local p3    # "network":I
    :goto_3
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 160
    .restart local v0    # "lineId":Ljava/lang/Long;
    .restart local v3    # "uri":Landroid/net/Uri;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    .restart local p1    # "srcMsisdn":Ljava/lang/String;
    .restart local p2    # "dstMsisdn":Ljava/lang/String;
    .restart local p3    # "network":I
    :catchall_1
    move-exception v2

    if-eqz v4, :cond_7

    invoke-static {v1, v4}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_7
    throw v2
.end method

.method public isNsdsServiceEnabled()Z
    .locals 7

    .line 227
    invoke-static {}, Lcom/sec/vsim/contracts/NSDSContract$Devices;->buildNsdsServiceStatusUri()Landroid/net/Uri;

    move-result-object v6

    .line 229
    .local v6, "uri":Landroid/net/Uri;
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 231
    .local v0, "cursor":Landroid/database/Cursor;
    const-string v1, "JanskyAccountManager"

    if-eqz v0, :cond_0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 232
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 234
    const-string v2, "1"

    const-string v3, "nsds_service_status"

    .line 235
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 234
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mIsNsdsServiceEnabled:Z

    .line 238
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isNsdsServiceEnabled: mIsNsdsServiceEnabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mIsNsdsServiceEnabled:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 229
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 241
    :cond_0
    const-string v2, "isNsdsServiceEnabled: no NsdsServiceStatus."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mIsNsdsServiceEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 246
    .end local v0    # "cursor":Landroid/database/Cursor;
    :cond_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mIsNsdsServiceEnabled:Z

    return v0

    .line 229
    .end local v6    # "uri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :goto_1
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 244
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "uri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/imsservice/JanskyAccountManager;
    :catchall_1
    move-exception v2

    if-eqz v0, :cond_2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v2
.end method

.method public registerForJanskyEvent(Landroid/os/Handler;ILjava/lang/Object;)V
    .locals 2
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 79
    const-string v0, "JanskyAccountManager"

    const-string/jumbo v1, "registerForJanskyEvent:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    new-instance v1, Lcom/sec/internal/ims/util/Registrant;

    invoke-direct {v1, p1, p2, p3}, Lcom/sec/internal/ims/util/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/RegistrantList;->add(Lcom/sec/internal/ims/util/Registrant;)V

    .line 81
    return-void
.end method

.method public unregisterForJanskyEvent(Landroid/os/Handler;)V
    .locals 1
    .param p1, "h"    # Landroid/os/Handler;

    .line 84
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/JanskyAccountManager;->mJanskyEventRegistrants:Lcom/sec/internal/ims/util/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 85
    return-void
.end method
