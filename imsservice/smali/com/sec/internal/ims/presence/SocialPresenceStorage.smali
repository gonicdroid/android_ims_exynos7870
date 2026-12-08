.class public Lcom/sec/internal/ims/presence/SocialPresenceStorage;
.super Ljava/lang/Object;
.source "SocialPresenceStorage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;,
        Lcom/sec/internal/ims/presence/SocialPresenceStorage$PresenceTable;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "SocialPresenceStorage"

.field private static final PRESENCE_PROJECTION:[Ljava/lang/String;


# instance fields
.field mCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

.field mContext:Landroid/content/Context;

.field private mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

.field private mPhoneId:I


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 301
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
    .locals 18

    .line 217
    const-string v0, "_id"

    const-string v1, "contact_id"

    const-string/jumbo v2, "raw_contact_id"

    const-string/jumbo v3, "tel_uri"

    const-string/jumbo v4, "uri"

    const-string/jumbo v5, "timestamp"

    const-string v6, "display_name"

    const-string/jumbo v7, "phone_number"

    const-string v8, "avatar_uri"

    const-string v9, "birthday"

    const-string v10, "email"

    const-string v11, "activities"

    const-string v12, "mood_text"

    const-string v13, "hyper"

    const-string v14, "facebook"

    const-string/jumbo v15, "twitter"

    const-string v16, "cyworld"

    const-string/jumbo v17, "phone_id"

    filled-new-array/range {v0 .. v17}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->PRESENCE_PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/presence/SocialPresenceCache;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cache"    # Lcom/sec/internal/ims/presence/SocialPresenceCache;
    .param p3, "phoneId"    # I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    const/4 v0, 0x0

    iput v0, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    .line 45
    iput-object p1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mContext:Landroid/content/Context;

    .line 47
    iput-object p2, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    .line 48
    new-instance v0, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    .line 49
    iput p3, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    .line 50
    return-void
.end method

.method private endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .line 354
    const-string v0, "SocialPresenceStorage"

    if-nez p1, :cond_0

    .line 355
    const-string v1, "endTransaction: db is null"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    return-void

    .line 360
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 365
    :goto_0
    goto :goto_1

    .line 363
    :catch_0
    move-exception v1

    .line 364
    .local v1, "e":Landroid/database/SQLException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endTransaction: SQLException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 361
    .end local v1    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v1

    .line 362
    .local v1, "e":Landroid/database/sqlite/SQLiteFullException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "endTransaction: SQLiteFullException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteFullException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_0

    .line 366
    :goto_1
    return-void
.end method

.method private fillPresenceInfo(Landroid/database/Cursor;)Lcom/sec/ims/presence/PresenceInfo;
    .locals 3
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 190
    new-instance v0, Lcom/sec/ims/presence/PresenceInfo$Builder;

    invoke-direct {v0}, Lcom/sec/ims/presence/PresenceInfo$Builder;-><init>()V

    .line 191
    const-string/jumbo v1, "tel_uri"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->tel_uri(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 192
    const-string/jumbo v1, "uri"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->uri(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 194
    const-string v1, "activities"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 193
    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->activities(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 196
    const-string v1, "avatar_uri"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 195
    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->avatar_uri(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 197
    const-string v1, "birthday"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->birthday(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 198
    const-string v1, "cyworld"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->cyworld(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 200
    const-string v1, "display_name"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->display_name(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 201
    const-string v1, "email"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->email(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 202
    const-string v1, "facebook"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->facebook(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 203
    const-string v1, "hyper"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->hyper(I)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 204
    const-string v1, "mood_text"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->mood_text(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 206
    const-string/jumbo v1, "phone_number"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 205
    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->phone_number(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 207
    const-string/jumbo v1, "timestamp"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/presence/PresenceInfo$Builder;->timestamp(J)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 208
    const-string/jumbo v1, "twitter"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->twitter(Ljava/lang/String;)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 209
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->state(I)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 210
    const-string/jumbo v1, "phone_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/ims/presence/PresenceInfo$Builder;->phoneId(I)Lcom/sec/ims/presence/PresenceInfo$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Lcom/sec/ims/presence/PresenceInfo$Builder;->build()Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v0

    .line 213
    .local v0, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    const-string v1, "_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/sec/ims/presence/PresenceInfo;->setId(J)V

    .line 214
    return-object v0
.end method

.method private fillPresenceInfo(Landroid/content/ContentValues;Lcom/sec/ims/presence/PresenceInfo;)V
    .locals 2
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "pi"    # Lcom/sec/ims/presence/PresenceInfo;

    .line 168
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getContactId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 169
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getContactId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "contact_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    :cond_0
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getRawContactId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 172
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getRawContactId()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "raw_contact_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    :cond_1
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tel_uri"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getUri()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "uri"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getTimestamp()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string/jumbo v1, "timestamp"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 177
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "display_name"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getAvatarUri()Ljava/lang/String;

    move-result-object v0

    const-string v1, "avatar_uri"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getBirthday()Ljava/lang/String;

    move-result-object v0

    const-string v1, "birthday"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getEmail()Ljava/lang/String;

    move-result-object v0

    const-string v1, "email"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getActivities()Ljava/lang/String;

    move-result-object v0

    const-string v1, "activities"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getHyper()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "hyper"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 183
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getFacebook()Ljava/lang/String;

    move-result-object v0

    const-string v1, "facebook"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 184
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getTwitter()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "twitter"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getCyworld()Ljava/lang/String;

    move-result-object v0

    const-string v1, "cyworld"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-virtual {p2}, Lcom/sec/ims/presence/PresenceInfo;->getPhoneId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "phone_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 187
    return-void
.end method

.method private remove(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V
    .locals 6
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 137
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget v0, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "remove: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " uris"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SocialPresenceStorage"

    invoke-static {v2, v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 139
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/ims/util/ImsUri;

    .line 141
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    const-string/jumbo v2, "tel_uri = ? AND phone_id = ?"

    .line 143
    .local v2, "where":Ljava/lang/String;
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const/4 v4, 0x1

    iget v5, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    const-string/jumbo v4, "presence"

    invoke-virtual {p1, v4, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 144
    .end local v1    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v2    # "where":Ljava/lang/String;
    goto :goto_0

    .line 145
    :cond_0
    return-void
.end method

.method private update(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)V
    .locals 8
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/presence/PresenceInfo;",
            ">;)V"
        }
    .end annotation

    .line 148
    .local p2, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/presence/PresenceInfo;>;"
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 149
    .local v0, "values":Landroid/content/ContentValues;
    iget v1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " PresenceInfo"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SocialPresenceStorage"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 151
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/ims/presence/PresenceInfo;

    .line 152
    .local v2, "pi":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 154
    invoke-direct {p0, v0, v2}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->fillPresenceInfo(Landroid/content/ContentValues;Lcom/sec/ims/presence/PresenceInfo;)V

    .line 155
    invoke-virtual {v2}, Lcom/sec/ims/presence/PresenceInfo;->getId()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x0

    const-string/jumbo v5, "presence"

    if-ltz v3, :cond_0

    invoke-virtual {v2}, Lcom/sec/ims/presence/PresenceInfo;->getPhoneId()I

    move-result v3

    iget v6, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    if-ne v3, v6, :cond_0

    .line 157
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_id="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/ims/presence/PresenceInfo;->getId()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 158
    .local v3, "where":Ljava/lang/String;
    invoke-virtual {p1, v5, v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 159
    .end local v3    # "where":Ljava/lang/String;
    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {p1, v5, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 161
    .local v3, "id":J
    invoke-virtual {v2, v3, v4}, Lcom/sec/ims/presence/PresenceInfo;->setId(J)V

    .line 164
    .end local v2    # "pi":Lcom/sec/ims/presence/PresenceInfo;
    .end local v3    # "id":J
    :goto_1
    goto :goto_0

    .line 165
    :cond_1
    return-void
.end method


# virtual methods
.method public get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;
    .locals 12
    .param p1, "teluri"    # Lcom/sec/ims/util/ImsUri;

    .line 280
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 281
    return-object v0

    .line 284
    :cond_0
    iget v1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "get: teluri-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SocialPresenceStorage"

    invoke-static {v3, v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 286
    const-string/jumbo v1, "tel_uri = ? AND phone_id = ?"

    .line 288
    .local v1, "selection":Ljava/lang/String;
    const/4 v2, 0x2

    new-array v8, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v2

    const/4 v2, 0x1

    iget v3, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v8, v2

    .line 290
    .local v8, "selectionArgs":[Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 291
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v3, 0x0

    .line 293
    .local v3, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    sget-object v6, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->PRESENCE_PROJECTION:[Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-string/jumbo v5, "presence"

    move-object v4, v2

    move-object v7, v1

    invoke-virtual/range {v4 .. v11}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 297
    .local v4, "cursor":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_1

    .line 298
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    .line 299
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->fillPresenceInfo(Landroid/database/Cursor;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v5

    .line 301
    :cond_1
    invoke-static {v0, v4}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 304
    .end local v4    # "cursor":Landroid/database/Cursor;
    return-object v3

    .line 293
    .restart local v4    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v1    # "selection":Ljava/lang/String;
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v3    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local v8    # "selectionArgs":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/presence/SocialPresenceStorage;
    .end local p1    # "teluri":Lcom/sec/ims/util/ImsUri;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 301
    .restart local v1    # "selection":Ljava/lang/String;
    .restart local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v3    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local v8    # "selectionArgs":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/presence/SocialPresenceStorage;
    .restart local p1    # "teluri":Lcom/sec/ims/util/ImsUri;
    :catchall_1
    move-exception v5

    if-eqz v4, :cond_2

    invoke-static {v0, v4}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_2
    throw v5
.end method

.method public get(Ljava/util/List;)Ljava/util/Map;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)",
            "Ljava/util/Map<",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/ims/presence/PresenceInfo;",
            ">;"
        }
    .end annotation

    .line 308
    .local p1, "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v1, p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 309
    return-object v0

    .line 311
    :cond_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    .line 312
    .local v2, "size":I
    iget v3, v1, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "get: querying "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " telUris"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "SocialPresenceStorage"

    invoke-static {v5, v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 313
    if-nez v2, :cond_1

    .line 314
    return-object v0

    .line 317
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 318
    .local v3, "sbSelection":Ljava/lang/StringBuilder;
    const-string/jumbo v4, "tel_uri"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    const-string v4, " in ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/ims/util/ImsUri;

    .line 321
    .local v6, "teluri":Lcom/sec/ims/util/ImsUri;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_2

    .line 323
    const-string v7, ","

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 325
    .end local v6    # "teluri":Lcom/sec/ims/util/ImsUri;
    :cond_2
    goto :goto_0

    .line 326
    :cond_3
    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 327
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " AND "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v6, "phone_id"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = ?"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 329
    .local v4, "selection":Ljava/lang/String;
    const/4 v6, 0x1

    new-array v11, v6, [Ljava/lang/String;

    const/4 v6, 0x0

    iget v7, v1, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v6

    .line 330
    .local v11, "selectionArgs":[Ljava/lang/String;
    iget v6, v1, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "get: selection = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v6, v7}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;ILjava/lang/String;)V

    .line 332
    iget-object v6, v1, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    invoke-virtual {v6}, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v6

    .line 333
    .local v6, "db":Landroid/database/sqlite/SQLiteDatabase;
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    move-object v15, v7

    .line 335
    .local v15, "piMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/PresenceInfo;>;"
    sget-object v9, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->PRESENCE_PROJECTION:[Ljava/lang/String;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-string/jumbo v8, "presence"

    move-object v7, v6

    move-object v10, v4

    invoke-virtual/range {v7 .. v14}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7

    .line 338
    .local v7, "cursor":Landroid/database/Cursor;
    if-eqz v7, :cond_5

    .line 339
    :try_start_0
    iget v8, v1, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "get: presenceInfo "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " from DB"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v8, v9}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 340
    invoke-interface {v7}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_5

    .line 341
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    .line 343
    :cond_4
    invoke-direct {v1, v7}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->fillPresenceInfo(Landroid/database/Cursor;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v5

    .line 344
    .local v5, "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-virtual {v5}, Lcom/sec/ims/presence/PresenceInfo;->getTelUri()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-interface {v15, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    nop

    .end local v5    # "presenceInfo":Lcom/sec/ims/presence/PresenceInfo;
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v5, :cond_4

    goto :goto_1

    .line 335
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v2    # "size":I
    .end local v3    # "sbSelection":Ljava/lang/StringBuilder;
    .end local v4    # "selection":Ljava/lang/String;
    .end local v6    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v7    # "cursor":Landroid/database/Cursor;
    .end local v11    # "selectionArgs":[Ljava/lang/String;
    .end local v15    # "piMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/PresenceInfo;>;"
    .end local p0    # "this":Lcom/sec/internal/ims/presence/SocialPresenceStorage;
    .end local p1    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 348
    .restart local v2    # "size":I
    .restart local v3    # "sbSelection":Ljava/lang/StringBuilder;
    .restart local v4    # "selection":Ljava/lang/String;
    .restart local v6    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v7    # "cursor":Landroid/database/Cursor;
    .restart local v11    # "selectionArgs":[Ljava/lang/String;
    .restart local v15    # "piMap":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/ims/presence/PresenceInfo;>;"
    .restart local p0    # "this":Lcom/sec/internal/ims/presence/SocialPresenceStorage;
    .restart local p1    # "telUriList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    :catchall_1
    move-exception v0

    move-object v8, v0

    invoke-static {v5, v7}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v8

    :cond_5
    :goto_1
    if-eqz v7, :cond_6

    invoke-static {v0, v7}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 350
    .end local v7    # "cursor":Landroid/database/Cursor;
    :cond_6
    return-object v15
.end method

.method public persist()V
    .locals 10

    .line 71
    const-string/jumbo v0, "persist: SQLiteDiskIOException: "

    iget v1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    const-string v2, "SocialPresenceStorage"

    const-string/jumbo v3, "persist: start"

    invoke-static {v2, v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;ILjava/lang/String;)V

    .line 73
    iget-object v1, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->getUpdatedUriList()Ljava/util/List;

    move-result-object v1

    .line 74
    .local v1, "urisToUpdate":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v3}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->getTrashedUriList()Ljava/util/List;

    move-result-object v3

    .line 76
    .local v3, "urisToDelete":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v4, 0x0

    .line 78
    .local v4, "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_0
    iget-object v5, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    invoke-virtual {v5}, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_3

    move-object v4, v5

    .line 82
    nop

    .line 84
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 87
    if-eqz v1, :cond_2

    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_2

    .line 88
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 89
    .local v5, "piListToUpdate":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/PresenceInfo;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/ims/util/ImsUri;

    .line 90
    .local v7, "uri":Lcom/sec/ims/util/ImsUri;
    iget-object v8, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mCache:Lcom/sec/internal/ims/presence/SocialPresenceCache;

    invoke-virtual {v8, v7}, Lcom/sec/internal/ims/presence/SocialPresenceCache;->get(Lcom/sec/ims/util/ImsUri;)Lcom/sec/ims/presence/PresenceInfo;

    move-result-object v8

    .line 91
    .local v8, "pi":Lcom/sec/ims/presence/PresenceInfo;
    if-eqz v8, :cond_0

    .line 92
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 94
    :cond_0
    const-string/jumbo v9, "persist: not found in cache."

    invoke-static {v2, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .end local v7    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v8    # "pi":Lcom/sec/ims/presence/PresenceInfo;
    :goto_1
    goto :goto_0

    .line 97
    :cond_1
    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->update(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Collection;)V

    goto :goto_2

    .line 110
    .end local v5    # "piListToUpdate":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/presence/PresenceInfo;>;"
    :catchall_0
    move-exception v0

    goto :goto_8

    .line 107
    :catch_0
    move-exception v0

    goto :goto_4

    .line 105
    :catch_1
    move-exception v0

    goto :goto_5

    .line 103
    :catch_2
    move-exception v5

    goto :goto_6

    .line 99
    :cond_2
    :goto_2
    if-eqz v3, :cond_3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 100
    invoke-direct {p0, v4, v3}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->remove(Landroid/database/sqlite/SQLiteDatabase;Ljava/util/List;)V

    .line 102
    :cond_3
    invoke-virtual {v4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/database/sqlite/SQLiteFullException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 110
    nop

    :goto_3
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 111
    goto :goto_7

    .line 108
    .local v0, "e":Landroid/database/SQLException;
    :goto_4
    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "persist: SQLException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/SQLException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    nop

    .end local v0    # "e":Landroid/database/SQLException;
    goto :goto_3

    .line 106
    .local v0, "e":Landroid/database/sqlite/SQLiteFullException;
    :goto_5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "persist: SQLiteFullException: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteFullException;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    nop

    .end local v0    # "e":Landroid/database/sqlite/SQLiteFullException;
    goto :goto_3

    .line 104
    .local v5, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 110
    nop

    .end local v5    # "e":Landroid/database/sqlite/SQLiteDiskIOException;
    goto :goto_3

    .line 114
    :goto_7
    const-string/jumbo v0, "persist: end"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    return-void

    .line 110
    :goto_8
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->endTransaction(Landroid/database/sqlite/SQLiteDatabase;)V

    throw v0

    .line 79
    :catch_3
    move-exception v5

    .line 80
    .restart local v5    # "e":Landroid/database/sqlite/SQLiteDiskIOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return-void
.end method

.method public reset()V
    .locals 5

    .line 118
    const-string v0, "SocialPresenceStorage"

    const-string/jumbo v1, "reset:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    const/4 v1, 0x0

    .line 122
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mDbHelper:Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;

    invoke-virtual {v2}, Lcom/sec/internal/ims/presence/SocialPresenceStorage$DatabaseHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 126
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    nop

    .line 128
    const-string/jumbo v1, "phone_id = ?"

    .line 129
    .local v1, "where":Ljava/lang/String;
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    iget v4, p0, Lcom/sec/internal/ims/presence/SocialPresenceStorage;->mPhoneId:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 131
    .local v2, "args":[Ljava/lang/String;
    const-string/jumbo v3, "presence"

    invoke-virtual {v0, v3, v1, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 134
    return-void

    .line 123
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v2    # "args":[Ljava/lang/String;
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    :catch_0
    move-exception v2

    .line 124
    .local v2, "e":Landroid/database/sqlite/SQLiteDiskIOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "reset: SQLiteDiskIOException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDiskIOException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    return-void
.end method
