.class public Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
.super Ljava/lang/Object;
.source "BufferDBTranslation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MessageStatus;,
        Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;
    }
.end annotation


# static fields
.field private static final CONTENT_URI_BUFFERDB:Landroid/net/Uri;

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final PROVIDER_NAME_BUFFERDB:Ljava/lang/String; = "com.samsung.rcs.cmstore"


# instance fields
.field private final MESSAGE_CONTENT_TYPE:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private final mDelimiter:Ljava/lang/String;

.field private final mResolver:Landroid/content/ContentResolver;

.field private final mTeleDBHelper:Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;

.field private final sFormatOfName:Ljava/text/SimpleDateFormat;


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 149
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

    .line 85
    const-class v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    .line 90
    nop

    .line 91
    const-string v0, "content://com.samsung.rcs.cmstore"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    .line 90
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    const-string v0, "application/vnd.gsma.rcs-ft-http+xml"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->MESSAGE_CONTENT_TYPE:Ljava/lang/String;

    .line 88
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mContext:Landroid/content/Context;

    .line 94
    const-string v0, ";"

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mDelimiter:Ljava/lang/String;

    .line 116
    iput-object p1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mContext:Landroid/content/Context;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    .line 118
    new-instance v0, Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;

    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mTeleDBHelper:Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;

    .line 119
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 120
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    const-string/jumbo v2, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 122
    return-void
.end method

.method private getAddrFromPatifipantTable(Ljava/lang/String;)Ljava/util/Set;
    .locals 7
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1495
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1496
    .local v0, "address":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSParticipantDB(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1497
    .local v1, "participantCursor":Landroid/database/Cursor;
    if-eqz v1, :cond_2

    .line 1498
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1500
    :cond_0
    const-string/jumbo v2, "uri"

    .line 1501
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 1500
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 1502
    .local v2, "telUri":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1503
    goto :goto_0

    .line 1505
    :cond_1
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v3

    .line 1506
    .local v3, "valueAddr":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "parsed valueAddr : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1507
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1509
    nop

    .end local v3    # "valueAddr":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "address is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1510
    .end local v2    # "telUri":Ljava/lang/String;
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    goto :goto_1

    .line 1496
    :catchall_0
    move-exception v2

    .end local v0    # "address":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v1    # "participantCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "chatId":Ljava/lang/String;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1513
    .restart local v0    # "address":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "participantCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "chatId":Ljava/lang/String;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_1
    if-eqz v1, :cond_3

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1514
    .end local v1    # "participantCursor":Landroid/database/Cursor;
    :cond_3
    return-object v0
.end method

.method private getAddrFromPduId(J)Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;
    .locals 11
    .param p1, "rowId"    # J

    .line 1947
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAddrFromPduId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1949
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1950
    .local v0, "from":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1951
    .local v1, "to":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1952
    .local v2, "bcc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 1953
    .local v3, "cc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryAddrBufferDB(J)Landroid/database/Cursor;

    move-result-object v4

    .line 1954
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_7

    .line 1955
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1957
    :cond_0
    const-string v5, "address"

    .line 1958
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 1957
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1959
    .local v5, "address":Ljava/lang/String;
    const-string/jumbo v6, "type"

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 1960
    .local v6, "direction":I
    const/4 v7, 0x0

    .line 1962
    .local v7, "temp":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    const/16 v8, 0x89

    if-ne v6, v8, :cond_1

    .line 1963
    move-object v7, v0

    goto :goto_0

    .line 1964
    :cond_1
    const/16 v8, 0x97

    if-ne v6, v8, :cond_2

    .line 1965
    move-object v7, v1

    goto :goto_0

    .line 1966
    :cond_2
    const/16 v8, 0x81

    if-ne v6, v8, :cond_3

    .line 1967
    move-object v7, v2

    goto :goto_0

    .line 1968
    :cond_3
    const/16 v8, 0x82

    if-ne v6, v8, :cond_6

    .line 1969
    move-object v7, v3

    .line 1975
    :goto_0
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1976
    goto :goto_2

    .line 1977
    :cond_4
    const-string v8, "insert-address-token"

    .line 1978
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1979
    nop

    .line 1980
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v8

    .line 1979
    invoke-direct {p0, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1982
    :cond_5
    invoke-direct {p0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1984
    :goto_1
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "address is "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1971
    :cond_6
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "value not supported: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1972
    nop

    .line 1985
    .end local v5    # "address":Ljava/lang/String;
    .end local v6    # "direction":I
    .end local v7    # "temp":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :goto_2
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_3

    .line 1988
    :cond_7
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getAddrFromPduId :: cursor is NULL"

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1990
    :cond_8
    :goto_3
    if-eqz v4, :cond_9

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1991
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_9
    new-instance v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;

    invoke-direct {v4, v0, v1, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;-><init>(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;)V

    return-object v4

    .line 1953
    .restart local v4    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v5

    .end local v0    # "from":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v1    # "to":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v2    # "bcc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v3    # "cc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "rowId":J
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1990
    .restart local v0    # "from":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v1    # "to":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v2    # "bcc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v3    # "cc":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "rowId":J
    :catchall_1
    move-exception v6

    if-eqz v4, :cond_a

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_a
    throw v6
.end method

.method private getChatObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;
    .locals 24
    .param p1, "cursor"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/sec/internal/omanetapi/nms/data/Object;",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation

    .line 1303
    move-object/from16 v1, p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1304
    return-object v0

    .line 1307
    :cond_0
    new-instance v2, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v2}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 1309
    .local v2, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    const/4 v3, 0x0

    .line 1310
    .local v3, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v4, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 1311
    .local v4, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1312
    .local v5, "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    const/4 v6, 0x0

    .line 1314
    .local v6, "isGroupChat":Z
    move-object/from16 v7, p1

    .line 1315
    .local v7, "cs":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v7}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-nez v8, :cond_1

    .line 1316
    nop

    .line 1446
    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1316
    return-object v0

    .line 1318
    :cond_1
    :try_start_1
    const-string v8, "chat_id"

    .line 1319
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 1318
    invoke-interface {v7, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 1320
    .local v8, "chatId":Ljava/lang/String;
    const-string v9, "direction"

    .line 1321
    invoke-interface {v7, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 1320
    invoke-interface {v7, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    int-to-long v9, v9

    .line 1322
    .local v9, "direction":J
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getChatObjectPairFromCursor :: direction : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1324
    new-instance v11, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v11}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v11, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 1325
    const-string/jumbo v11, "status"

    .line 1326
    invoke-interface {v7, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 1325
    invoke-interface {v7, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 1327
    .local v11, "readMessage":I
    const-string v12, "ft_status"

    .line 1328
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 1327
    invoke-interface {v7, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 1329
    .local v12, "readFt":I
    sget-object v13, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    const-string v14, "\\Flagged"

    if-eq v11, v13, :cond_3

    :try_start_2
    sget-object v13, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1330
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v13

    if-eq v12, v13, :cond_3

    sget-object v13, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1331
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v13

    int-to-long v0, v13

    cmp-long v0, v9, v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1336
    :cond_2
    iget-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1314
    .end local v8    # "chatId":Ljava/lang/String;
    .end local v9    # "direction":J
    .end local v11    # "readMessage":I
    .end local v12    # "readFt":I
    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v23, v3

    move-object v3, v0

    goto/16 :goto_9

    .line 1332
    .restart local v8    # "chatId":Ljava/lang/String;
    .restart local v9    # "direction":J
    .restart local v11    # "readMessage":I
    .restart local v12    # "readFt":I
    :cond_3
    :goto_0
    :try_start_3
    iget-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v1, "\\Seen"

    filled-new-array {v14, v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 1340
    :goto_1
    move-object/from16 v1, p0

    :try_start_4
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v13, Ljava/util/Date;

    const-string v14, "inserted_timestamp"

    .line 1341
    invoke-interface {v7, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 1340
    move/from16 v16, v11

    move/from16 v17, v12

    .end local v11    # "readMessage":I
    .end local v12    # "readFt":I
    .local v16, "readMessage":I
    .local v17, "readFt":I
    invoke-interface {v7, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    invoke-direct {v13, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1342
    .local v0, "date":Ljava/lang/String;
    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v0, v12, v13

    invoke-virtual {v4, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 1346
    sget-object v12, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "getChatObjectPairFromCursor :: date : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1348
    invoke-direct {v1, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getAddrFromPatifipantTable(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v12
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    .line 1349
    .local v12, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v12, :cond_4

    .line 1350
    nop

    .line 1446
    const/4 v11, 0x0

    invoke-static {v11, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1350
    return-object v11

    .line 1352
    :cond_4
    :try_start_5
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    const-string/jumbo v18, "yes"

    const-string v19, "no"

    if-le v14, v11, :cond_5

    .line 1353
    :try_start_6
    filled-new-array/range {v18 .. v18}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1356
    const/4 v6, 0x1

    goto :goto_2

    .line 1314
    .end local v0    # "date":Ljava/lang/String;
    .end local v8    # "chatId":Ljava/lang/String;
    .end local v9    # "direction":J
    .end local v12    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    :catchall_1
    move-exception v0

    move-object/from16 v23, v3

    move-object v3, v0

    goto/16 :goto_9

    .line 1358
    .restart local v0    # "date":Ljava/lang/String;
    .restart local v8    # "chatId":Ljava/lang/String;
    .restart local v9    # "direction":J
    .restart local v12    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    :cond_5
    :try_start_7
    filled-new-array/range {v19 .. v19}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V

    .line 1362
    :goto_2
    sget-object v14, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v14
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    int-to-long v13, v14

    cmp-long v13, v9, v13

    if-nez v13, :cond_8

    .line 1363
    :try_start_8
    const-string/jumbo v13, "remote_uri"

    .line 1364
    invoke-interface {v7, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 1363
    invoke-interface {v7, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 1365
    .local v13, "remoteURI":Ljava/lang/String;
    if-nez v13, :cond_6

    .line 1366
    nop

    .line 1446
    const/4 v11, 0x0

    invoke-static {v11, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1366
    return-object v11

    .line 1368
    :cond_6
    :try_start_9
    invoke-static {v13}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v14

    .line 1369
    .local v14, "address":Ljava/lang/String;
    sget-object v15, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v20, v0

    .end local v0    # "date":Ljava/lang/String;
    .local v20, "date":Ljava/lang/String;
    const-string/jumbo v0, "parsed address : "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v14}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1370
    const-string v0, "IN"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1373
    const/4 v0, 0x1

    new-array v11, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v14, v11, v0

    invoke-virtual {v4, v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1377
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v11, 0x1

    if-gt v0, v11, :cond_7

    .line 1378
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v11, "one on one message"

    invoke-static {v0, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1379
    invoke-interface {v12}, Ljava/util/Set;->clear()V

    goto :goto_3

    .line 1381
    :cond_7
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v11, "group message"

    invoke-static {v0, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1382
    invoke-interface {v12, v14}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1385
    :goto_3
    nop

    .line 1386
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 1385
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1388
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v12, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 1389
    .end local v13    # "remoteURI":Ljava/lang/String;
    .end local v14    # "address":Ljava/lang/String;
    goto :goto_4

    .end local v20    # "date":Ljava/lang/String;
    .restart local v0    # "date":Ljava/lang/String;
    :cond_8
    move-object/from16 v20, v0

    .end local v0    # "date":Ljava/lang/String;
    .restart local v20    # "date":Ljava/lang/String;
    :try_start_a
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    int-to-long v13, v0

    cmp-long v0, v9, v13

    if-nez v0, :cond_13

    .line 1390
    const-string v0, "OUT"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1394
    invoke-interface {v12}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v12, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1396
    const/4 v0, 0x1

    new-array v11, v0, [Ljava/lang/String;

    .line 1398
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 1397
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x0

    aput-object v0, v11, v13

    .line 1396
    invoke-virtual {v4, v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1405
    :goto_4
    const-string v0, "chat-message"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1410
    const-string v0, "imdn_message_id"

    .line 1411
    invoke-interface {v7, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1410
    invoke-interface {v7, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1412
    .local v0, "correlationId":Ljava/lang/String;
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getChatObjectPairFromCursor :: correlationId : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v11, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1413
    iput-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    .line 1415
    const-string v11, "file_path"

    .line 1416
    invoke-interface {v7, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 1415
    invoke-interface {v7, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 1417
    .local v11, "filepath":Ljava/lang/String;
    sget-object v13, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "getChatObjectPairFromCursor :: filepath : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    const-string v13, "body"

    invoke-interface {v7, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    invoke-interface {v7, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1419
    .local v13, "body":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v21, v0

    .end local v0    # "correlationId":Ljava/lang/String;
    .local v21, "correlationId":Ljava/lang/String;
    const-string v0, "getChatObjectPairFromCursor :: body : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1420
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    if-eqz v0, :cond_9

    :try_start_b
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    if-eqz v0, :cond_9

    .line 1421
    nop

    .line 1446
    const/4 v0, 0x0

    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1421
    return-object v0

    .line 1423
    :cond_9
    :try_start_c
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    if-nez v0, :cond_a

    .line 1424
    :try_start_d
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v14, "form-data;name=\"attachments\";filename=\"sms.txt\""

    const-string/jumbo v15, "text/plain"

    invoke-direct {v0, v14, v15, v13}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1428
    .local v0, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 1429
    move-object/from16 v23, v3

    .end local v0    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_5

    :cond_a
    :try_start_e
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 1431
    const-string v0, "file_name"

    .line 1432
    invoke-interface {v7, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1431
    invoke-interface {v7, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1433
    .local v0, "filename":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "attachment;filename=\""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "\""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1435
    .local v14, "contentDisposition":Ljava/lang/String;
    const-string v15, "content_type"

    .line 1436
    invoke-interface {v7, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 1435
    invoke-interface {v7, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 1437
    .local v15, "contentType":Ljava/lang/String;
    move-object/from16 v22, v0

    .end local v0    # "filename":Ljava/lang/String;
    .local v22, "filename":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {v1, v11, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    .line 1438
    .local v0, "data":[B
    if-eqz v0, :cond_11

    move-object/from16 v23, v3

    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v23, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_start_f
    array-length v3, v0

    if-eqz v3, :cond_10

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_b

    move-object v3, v15

    goto/16 :goto_7

    .line 1441
    :cond_b
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v3, v14, v15, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1442
    .local v3, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 1443
    nop

    .line 1446
    .end local v0    # "data":[B
    .end local v3    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .end local v9    # "direction":J
    .end local v11    # "filepath":Ljava/lang/String;
    .end local v12    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v13    # "body":Ljava/lang/String;
    .end local v14    # "contentDisposition":Ljava/lang/String;
    .end local v15    # "contentType":Ljava/lang/String;
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v20    # "date":Ljava/lang/String;
    .end local v21    # "correlationId":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    :goto_5
    const/4 v0, 0x0

    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1448
    .end local v7    # "cs":Landroid/database/Cursor;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 1449
    invoke-direct {v1, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSSessionDB(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 1450
    .local v3, "sessionCursor":Landroid/database/Cursor;
    if-eqz v3, :cond_e

    .line 1451
    :try_start_10
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1452
    const-string v0, "conversation_id"

    .line 1453
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1452
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1454
    .local v0, "conversationId":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getChatObjectPairFromCursor :: conversationId : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1456
    const/4 v7, 0x1

    new-array v9, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v0, v9, v7

    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setConversationId([Ljava/lang/String;)V

    .line 1459
    if-eqz v6, :cond_e

    .line 1461
    const-string/jumbo v7, "subject"

    .line 1462
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 1461
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1463
    .local v7, "subject":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getChatObjectPairFromCursor :: subject : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1464
    if-nez v7, :cond_c

    .line 1465
    const-string v9, ""

    move-object v7, v9

    .line 1467
    :cond_c
    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    aput-object v7, v9, v10

    invoke-virtual {v4, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setSubject([Ljava/lang/String;)V

    .line 1470
    const-string v9, "chat_type"

    .line 1471
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 1470
    invoke-interface {v3, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Lcom/sec/internal/ims/im/ChatData$ChatType;->fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v9

    .line 1472
    .local v9, "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getChatObjectPairFromCursor :: chatType : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1473
    sget-object v10, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne v9, v10, :cond_d

    .line 1474
    filled-new-array/range {v18 .. v18}, [Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setOpenGroup([Ljava/lang/String;)V

    goto :goto_6

    .line 1476
    :cond_d
    filled-new-array/range {v19 .. v19}, [Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setOpenGroup([Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    goto :goto_6

    .line 1449
    .end local v0    # "conversationId":Ljava/lang/String;
    .end local v7    # "subject":Ljava/lang/String;
    .end local v9    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :catchall_2
    move-exception v0

    move-object v7, v0

    .end local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v3    # "sessionCursor":Landroid/database/Cursor;
    .end local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v6    # "isGroupChat":Z
    .end local v8    # "chatId":Ljava/lang/String;
    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_11
    throw v7
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    .line 1481
    .restart local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v3    # "sessionCursor":Landroid/database/Cursor;
    .restart local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v6    # "isGroupChat":Z
    .restart local v8    # "chatId":Ljava/lang/String;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_3
    move-exception v0

    move-object v9, v0

    invoke-static {v7, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v9

    :cond_e
    :goto_6
    if-eqz v3, :cond_f

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1484
    .end local v3    # "sessionCursor":Landroid/database/Cursor;
    :cond_f
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v0

    .line 1485
    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v0, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    iput-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 1487
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v7, "form-data;name=\"attachments\""

    const-string v9, "multipart/mixed"

    invoke-direct {v3, v7, v9, v5}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1490
    .local v3, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v7, Landroid/util/Pair;

    invoke-direct {v7, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v7

    .line 1438
    .end local v3    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .local v0, "data":[B
    .local v7, "cs":Landroid/database/Cursor;
    .local v9, "direction":J
    .restart local v11    # "filepath":Ljava/lang/String;
    .restart local v12    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v13    # "body":Ljava/lang/String;
    .restart local v14    # "contentDisposition":Ljava/lang/String;
    .restart local v15    # "contentType":Ljava/lang/String;
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v20    # "date":Ljava/lang/String;
    .restart local v21    # "correlationId":Ljava/lang/String;
    .restart local v22    # "filename":Ljava/lang/String;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :cond_10
    move-object v3, v15

    .end local v15    # "contentType":Ljava/lang/String;
    .local v3, "contentType":Ljava/lang/String;
    goto :goto_7

    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v3, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v15    # "contentType":Ljava/lang/String;
    :cond_11
    move-object/from16 v23, v3

    move-object v3, v15

    .line 1439
    .end local v15    # "contentType":Ljava/lang/String;
    .local v3, "contentType":Ljava/lang/String;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :goto_7
    nop

    .line 1446
    const/4 v15, 0x0

    invoke-static {v15, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1439
    return-object v15

    .line 1444
    .end local v0    # "data":[B
    .end local v14    # "contentDisposition":Ljava/lang/String;
    .end local v22    # "filename":Ljava/lang/String;
    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v3, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :cond_12
    move-object/from16 v23, v3

    .line 1446
    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    const/4 v0, 0x0

    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1444
    return-object v0

    .line 1401
    .end local v11    # "filepath":Ljava/lang/String;
    .end local v13    # "body":Ljava/lang/String;
    .end local v21    # "correlationId":Ljava/lang/String;
    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :cond_13
    move-object/from16 v23, v3

    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_start_12
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Unrecognized diretion: "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_4

    .line 1402
    nop

    .line 1446
    const/4 v0, 0x0

    invoke-static {v0, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1402
    return-object v0

    .line 1314
    .end local v8    # "chatId":Ljava/lang/String;
    .end local v9    # "direction":J
    .end local v12    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v20    # "date":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v3, v0

    goto :goto_9

    .end local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :catchall_5
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_8

    :catchall_6
    move-exception v0

    :goto_8
    move-object/from16 v23, v3

    move-object v3, v0

    .end local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v6    # "isGroupChat":Z
    .end local v7    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :goto_9
    :try_start_13
    throw v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 1446
    .restart local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v6    # "isGroupChat":Z
    .restart local v7    # "cs":Landroid/database/Cursor;
    .restart local v23    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_7
    move-exception v0

    move-object v8, v0

    invoke-static {v3, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v8
.end method

.method private getDataFromPartFile(J)[B
    .locals 9
    .param p1, "partID"    # J

    .line 2044
    const-string v0, "getDataFromPartFile is.close() error: "

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://mms/part/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 2045
    .local v1, "partURI":Landroid/net/Uri;
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2046
    .local v2, "baos":Ljava/io/ByteArrayOutputStream;
    const/4 v3, 0x0

    .line 2048
    .local v3, "is":Ljava/io/InputStream;
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mTeleDBHelper:Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;

    invoke-virtual {v4, v1}, Lcom/sec/internal/ims/cmstore/TelephonyDbHelper;->getInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v4

    move-object v3, v4

    .line 2049
    if-eqz v3, :cond_0

    .line 2050
    const/16 v4, 0x100

    new-array v4, v4, [B

    .line 2051
    .local v4, "buffer":[B
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 2052
    .local v5, "len":I
    :goto_0
    if-ltz v5, :cond_0

    .line 2053
    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 2054
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v5, v6

    goto :goto_0

    .line 2061
    .end local v4    # "buffer":[B
    .end local v5    # "len":I
    :cond_0
    if-eqz v3, :cond_1

    .line 2063
    :try_start_1
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 2066
    :goto_1
    goto :goto_2

    .line 2064
    :catch_0
    move-exception v4

    .line 2065
    .local v4, "e":Ljava/io/IOException;
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .end local v4    # "e":Ljava/io/IOException;
    goto :goto_1

    .line 2069
    :cond_1
    :goto_2
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    .line 2061
    :catchall_0
    move-exception v4

    goto :goto_4

    .line 2057
    :catch_1
    move-exception v4

    .line 2058
    .restart local v4    # "e":Ljava/io/IOException;
    :try_start_2
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getDataFromPartFile error: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2059
    const/4 v5, 0x0

    .line 2061
    if-eqz v3, :cond_2

    .line 2063
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    .line 2066
    goto :goto_3

    .line 2064
    :catch_2
    move-exception v6

    .line 2065
    .local v6, "e":Ljava/io/IOException;
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2059
    .end local v6    # "e":Ljava/io/IOException;
    :cond_2
    :goto_3
    return-object v5

    .line 2061
    .end local v4    # "e":Ljava/io/IOException;
    :goto_4
    if-eqz v3, :cond_3

    .line 2063
    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    .line 2066
    goto :goto_5

    .line 2064
    :catch_3
    move-exception v5

    .line 2065
    .local v5, "e":Ljava/io/IOException;
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2066
    .end local v5    # "e":Ljava/io/IOException;
    :cond_3
    :goto_5
    throw v4
.end method

.method private getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .param p1, "number"    # Ljava/lang/String;

    .line 2290
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getE164FormatNumber: old["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2291
    invoke-static {}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->getInstance()Lcom/google/i18n/phonenumbers/PhoneNumberUtil;

    move-result-object v0

    .line 2293
    .local v0, "phoneUtil":Lcom/google/i18n/phonenumbers/PhoneNumberUtil;
    :try_start_0
    const-string v1, "US"

    invoke-virtual {v0, p1, v1}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;

    move-result-object v1

    .line 2294
    .local v1, "usNumberProto":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->isValidNumber(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2295
    sget-object v3, Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;->E164:Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;

    invoke-virtual {v0, v1, v3}, Lcom/google/i18n/phonenumbers/PhoneNumberUtil;->format(Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;Lcom/google/i18n/phonenumbers/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;

    move-result-object v3

    .line 2296
    .local v3, "e164":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getE164FormatNumber: E164["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2297
    return-object v3

    .line 2299
    .end local v3    # "e164":Ljava/lang/String;
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "number is invalid, return original number"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lcom/google/i18n/phonenumbers/NumberParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2303
    nop

    .end local v1    # "usNumberProto":Lcom/google/i18n/phonenumbers/Phonenumber$PhoneNumber;
    goto :goto_0

    .line 2301
    :catch_0
    move-exception v1

    .line 2302
    .local v1, "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NumberParseException was thrown: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/google/i18n/phonenumbers/NumberParseException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2304
    .end local v1    # "e":Lcom/google/i18n/phonenumbers/NumberParseException;
    :goto_0
    return-object p1
.end method

.method private getFaxHttpPayloadFromCursor(Landroid/database/Cursor;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .locals 13
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 1164
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getFaxHttpPayloadFromCursor"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1167
    .local v0, "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    move-object v1, p1

    .line 1168
    .local v1, "cs":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1170
    const-string v3, "file_path"

    .line 1171
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1170
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1172
    .local v3, "filePath":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1173
    .local v4, "data":[B
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 1174
    sget-object v5, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {p0, v3, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v5

    .line 1177
    :cond_0
    if-nez v4, :cond_1

    .line 1178
    nop

    .line 1205
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1178
    return-object v2

    .line 1181
    :cond_1
    :try_start_1
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getFaxHttpPayloadFromCursor data size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1182
    const-string v5, "file_name"

    .line 1183
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 1182
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1184
    .local v5, "filename":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getFaxHttpPayloadFromCursor filename: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1185
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "attachment;filename=\""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1188
    .local v6, "contentDisposition":Ljava/lang/String;
    const-string v7, "content_type"

    .line 1189
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 1188
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1191
    .local v7, "contentType":Ljava/lang/String;
    new-instance v8, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v8, v6, v7, v4}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1192
    .local v8, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    const-string v9, "base64"

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->setContentTransferEncoding(Ljava/lang/String;)V

    .line 1193
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getFaxHttpPayloadFromCursor HttpPostBody one attachment: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1195
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1193
    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1198
    new-instance v9, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v10, "form-data;name=\"attachments\""

    const-string v11, "multipart/mixed"

    invoke-direct {v9, v10, v11, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1201
    .local v9, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getFaxHttpPayloadFromCursor HttpPostBody: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1202
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1201
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1203
    nop

    .line 1205
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1203
    return-object v9

    .line 1167
    .end local v3    # "filePath":Ljava/lang/String;
    .end local v4    # "data":[B
    .end local v5    # "filename":Ljava/lang/String;
    .end local v6    # "contentDisposition":Ljava/lang/String;
    .end local v7    # "contentType":Ljava/lang/String;
    .end local v8    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .end local v9    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :catchall_0
    move-exception v2

    .end local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1205
    .restart local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    if-eqz v1, :cond_3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1206
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_3
    return-object v2
.end method

.method private getFaxObjectFromBufferDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;
    .locals 17
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 1211
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, ";"

    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getFaxObjectFromBufferDB"

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1212
    new-instance v3, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v3}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 1215
    .local v3, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-wide v4, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {v1, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v4

    .line 1216
    .local v4, "faxCursor":Landroid/database/Cursor;
    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 1217
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 1219
    const/4 v6, 0x0

    .line 1220
    .local v6, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v7, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 1222
    .local v7, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    iget-object v8, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v9, Ljava/util/Date;

    const-string v10, "date"

    .line 1223
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 1222
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    .line 1224
    .local v8, "date":Ljava/lang/String;
    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/String;

    const/4 v11, 0x0

    aput-object v8, v10, v11

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 1228
    const-string v10, "fax-message"

    filled-new-array {v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1232
    const-string/jumbo v10, "recipients"

    .line 1233
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 1232
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1235
    .local v10, "to":Ljava/lang/String;
    const-string v12, "OUT"

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1239
    invoke-virtual {v10, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    if-ltz v12, :cond_1

    .line 1240
    sget-object v12, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v13, "multiple recipient for Fax"

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1241
    invoke-virtual {v10, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1242
    .local v0, "result":[Ljava/lang/String;
    move v12, v11

    .local v12, "i":I
    :goto_0
    array-length v13, v0

    if-ge v12, v13, :cond_0

    .line 1243
    aget-object v13, v0, v12

    invoke-static {v13}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    aput-object v13, v0, v12

    .line 1242
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 1245
    .end local v12    # "i":I
    :cond_0
    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1246
    .end local v0    # "result":[Ljava/lang/String;
    goto :goto_1

    .line 1247
    :cond_1
    invoke-static {v10}, Lcom/sec/internal/ims/cmstore/utils/Util;->getTelUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 1248
    new-array v0, v9, [Ljava/lang/String;

    aput-object v10, v0, v11

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1253
    :goto_1
    new-array v0, v9, [Ljava/lang/String;

    iget-object v12, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mLine:Ljava/lang/String;

    aput-object v12, v0, v11

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1256
    const-string v0, "file_name"

    .line 1257
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1256
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 1258
    .local v12, "filename":Ljava/lang/String;
    const-string v0, "."

    invoke-virtual {v12, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    move v13, v0

    .line 1259
    .local v13, "extOffset":I
    add-int/lit8 v0, v13, 0x1

    invoke-virtual {v12, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    sget-object v14, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 1260
    .local v14, "ext":Ljava/lang/String;
    invoke-static {v14}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 1261
    .local v15, "contentType":Ljava/lang/String;
    new-array v0, v9, [Ljava/lang/String;

    aput-object v15, v0, v11

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setContentType([Ljava/lang/String;)V

    .line 1266
    const-string v0, "1.0"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMimeVersion([Ljava/lang/String;)V

    .line 1270
    const-string/jumbo v0, "transaction_id"

    .line 1271
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1270
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    .line 1272
    .local v16, "faxId":Ljava/lang/String;
    new-array v0, v9, [Ljava/lang/String;

    aput-object v16, v0, v11

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setClientCorrelator([Ljava/lang/String;)V

    .line 1276
    const-string/jumbo v0, "true"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setReportRequested([Ljava/lang/String;)V

    .line 1280
    new-array v0, v9, [Ljava/lang/String;

    .line 1281
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateHash()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v0, v11

    .line 1280
    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageId([Ljava/lang/String;)V

    .line 1284
    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v0

    move-object v6, v0

    .line 1285
    iput-object v6, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1288
    :try_start_1
    new-instance v0, Ljava/net/URL;

    const-string v9, "/Media Folder/Fax Media"

    invoke-direct {v0, v9}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->parentFolder:Ljava/net/URL;
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1292
    goto :goto_2

    .line 1289
    :catch_0
    move-exception v0

    .line 1290
    .local v0, "e":Ljava/net/MalformedURLException;
    :try_start_2
    iput-object v5, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->parentFolder:Ljava/net/URL;

    .line 1291
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1215
    .end local v0    # "e":Ljava/net/MalformedURLException;
    .end local v6    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v7    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v8    # "date":Ljava/lang/String;
    .end local v10    # "to":Ljava/lang/String;
    .end local v12    # "filename":Ljava/lang/String;
    .end local v13    # "extOffset":I
    .end local v14    # "ext":Ljava/lang/String;
    .end local v15    # "contentType":Ljava/lang/String;
    .end local v16    # "faxId":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v3    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v4    # "faxCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1295
    .restart local v3    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v4    # "faxCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_2
    :goto_2
    if-eqz v4, :cond_3

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1296
    .end local v4    # "faxCursor":Landroid/database/Cursor;
    :cond_3
    return-object v3
.end method

.method private getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B
    .locals 9
    .param p1, "filePath"    # Ljava/lang/String;
    .param p2, "encoding"    # Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    .line 2244
    const-string v0, "getRcsFilePayloadFromPath :: "

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getFileContentInBytes: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2245
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2246
    .local v1, "baos":Ljava/io/ByteArrayOutputStream;
    const/4 v2, 0x0

    .line 2248
    .local v2, "is":Ljava/io/FileInputStream;
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    move-object v2, v3

    .line 2249
    const/16 v3, 0x100

    new-array v3, v3, [B

    .line 2251
    .local v3, "buffer":[B
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v4

    .line 2252
    .local v4, "read":I
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getRcsFilePayloadFromPath, bytes "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2253
    :goto_0
    const/4 v5, 0x0

    if-ltz v4, :cond_0

    .line 2254
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 2255
    invoke-virtual {v2, v3}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    move v4, v5

    goto :goto_0

    .line 2258
    :cond_0
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getRcsFilePayloadFromPath, all bytes: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2259
    sget-object v6, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-virtual {v6, p2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 2260
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-static {v6, v5}, Landroid/util/Base64;->encode([BI)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2271
    nop

    .line 2273
    :try_start_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 2276
    goto :goto_1

    .line 2274
    :catch_0
    move-exception v5

    .line 2275
    .local v5, "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2278
    .end local v5    # "e":Ljava/io/IOException;
    :goto_1
    nop

    .line 2280
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 2283
    goto :goto_2

    .line 2281
    :catch_1
    move-exception v5

    .line 2282
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2260
    .end local v5    # "e":Ljava/io/IOException;
    :goto_2
    return-object v0

    .line 2262
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2271
    nop

    .line 2273
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    .line 2276
    goto :goto_3

    .line 2274
    :catch_2
    move-exception v5

    .line 2275
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2278
    .end local v5    # "e":Ljava/io/IOException;
    :goto_3
    nop

    .line 2280
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    .line 2283
    goto :goto_4

    .line 2281
    :catch_3
    move-exception v5

    .line 2282
    .restart local v5    # "e":Ljava/io/IOException;
    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    .line 2262
    .end local v5    # "e":Ljava/io/IOException;
    :goto_4
    return-object v0

    .line 2271
    .end local v3    # "buffer":[B
    .end local v4    # "read":I
    :catchall_0
    move-exception v0

    goto :goto_9

    .line 2267
    :catch_4
    move-exception v3

    .line 2268
    .local v3, "e":Ljava/io/IOException;
    :try_start_6
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2269
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 2271
    .end local v3    # "e":Ljava/io/IOException;
    nop

    .line 2273
    :try_start_7
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_5

    .line 2276
    goto :goto_5

    .line 2274
    :catch_5
    move-exception v0

    .line 2275
    .local v0, "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2278
    .end local v0    # "e":Ljava/io/IOException;
    :goto_5
    if-eqz v2, :cond_2

    .line 2280
    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    .line 2283
    :goto_6
    goto :goto_8

    .line 2281
    :catch_6
    move-exception v0

    .line 2282
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .end local v0    # "e":Ljava/io/IOException;
    goto :goto_6

    .line 2264
    :catch_7
    move-exception v3

    .line 2265
    .local v3, "e":Ljava/io/FileNotFoundException;
    :try_start_9
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2266
    invoke-virtual {v3}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 2271
    .end local v3    # "e":Ljava/io/FileNotFoundException;
    nop

    .line 2273
    :try_start_a
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_8

    .line 2276
    goto :goto_7

    .line 2274
    :catch_8
    move-exception v0

    .line 2275
    .restart local v0    # "e":Ljava/io/IOException;
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 2278
    .end local v0    # "e":Ljava/io/IOException;
    :goto_7
    if-eqz v2, :cond_2

    .line 2280
    :try_start_b
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_6

    goto :goto_6

    .line 2286
    :cond_2
    :goto_8
    const/4 v0, 0x0

    return-object v0

    .line 2273
    :goto_9
    :try_start_c
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_9

    .line 2276
    goto :goto_a

    .line 2274
    :catch_9
    move-exception v3

    .line 2275
    .local v3, "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 2278
    .end local v3    # "e":Ljava/io/IOException;
    :goto_a
    if-eqz v2, :cond_3

    .line 2280
    :try_start_d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_a

    .line 2283
    goto :goto_b

    .line 2281
    :catch_a
    move-exception v3

    .line 2282
    .restart local v3    # "e":Ljava/io/IOException;
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 2283
    .end local v3    # "e":Ljava/io/IOException;
    :cond_3
    :goto_b
    throw v0
.end method

.method private getFtObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;
    .locals 41
    .param p1, "cursor"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/sec/internal/omanetapi/nms/data/Object;",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation

    .line 1520
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x0

    if-nez v2, :cond_0

    .line 1521
    return-object v0

    .line 1524
    :cond_0
    const/4 v3, 0x0

    .line 1525
    .local v3, "chatId":Ljava/lang/String;
    new-instance v4, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v4}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 1527
    .local v4, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    const/4 v5, 0x0

    .line 1528
    .local v5, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v6, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 1529
    .local v6, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 1530
    .local v7, "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    const/4 v8, 0x0

    .line 1532
    .local v8, "isGroupChat":Z
    move-object/from16 v9, p1

    .line 1533
    .local v9, "cs":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    if-nez v10, :cond_1

    .line 1534
    nop

    .line 1726
    invoke-static {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1534
    return-object v0

    .line 1536
    :cond_1
    :try_start_1
    const-string v10, "chat_id"

    .line 1537
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 1536
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object v3, v10

    .line 1538
    const-string v10, "direction"

    .line 1539
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 1538
    invoke-interface {v9, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    int-to-long v10, v10

    .line 1540
    .local v10, "direction":J
    sget-object v12, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getFtObjectPairFromCursor :: direction : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1542
    new-instance v12, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v12}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v12, v4, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 1544
    const-string/jumbo v12, "status"

    .line 1545
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 1544
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 1546
    .local v12, "readMessage":I
    const-string v13, "ft_status"

    .line 1547
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 1546
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    .line 1548
    .local v13, "readFt":I
    sget-object v14, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_10

    const-string v15, "\\Flagged"

    if-eq v12, v14, :cond_3

    :try_start_2
    sget-object v14, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1549
    invoke-virtual {v14}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v14

    if-eq v13, v14, :cond_3

    sget-object v14, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1550
    invoke-virtual {v14}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v14

    int-to-long v0, v14

    cmp-long v0, v10, v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 1555
    :cond_2
    iget-object v0, v4, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1532
    .end local v10    # "direction":J
    .end local v12    # "readMessage":I
    .end local v13    # "readFt":I
    :catchall_0
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v29, v3

    move-object/from16 v21, v5

    move-object v5, v6

    move/from16 v27, v8

    move-object v3, v0

    goto/16 :goto_11

    .line 1551
    .restart local v10    # "direction":J
    .restart local v12    # "readMessage":I
    .restart local v13    # "readFt":I
    :cond_3
    :goto_0
    :try_start_3
    iget-object v0, v4, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v1, "\\Seen"

    filled-new-array {v15, v1}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_f

    .line 1560
    :goto_1
    move-object/from16 v1, p0

    :try_start_4
    iget-object v0, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v14, Ljava/util/Date;

    const-string v15, "inserted_timestamp"

    .line 1561
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 1560
    move/from16 v16, v12

    move/from16 v17, v13

    .end local v12    # "readMessage":I
    .end local v13    # "readFt":I
    .local v16, "readMessage":I
    .local v17, "readFt":I
    invoke-interface {v9, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v12

    invoke-direct {v14, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1562
    .local v0, "date":Ljava/lang/String;
    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object v0, v13, v14

    invoke-virtual {v6, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 1566
    sget-object v13, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getFtObjectPairFromCursor :: date : "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1568
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getAddrFromPatifipantTable(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_10

    .line 1569
    .local v13, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v13, :cond_4

    .line 1570
    nop

    .line 1726
    const/4 v12, 0x0

    invoke-static {v12, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1570
    return-object v12

    .line 1572
    :cond_4
    :try_start_5
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v14
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_10

    const-string/jumbo v15, "yes"

    const-string v18, "no"

    if-le v14, v12, :cond_5

    .line 1573
    :try_start_6
    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1576
    const/4 v8, 0x1

    goto :goto_2

    .line 1532
    .end local v0    # "date":Ljava/lang/String;
    .end local v10    # "direction":J
    .end local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    :catchall_1
    move-exception v0

    move-object/from16 v29, v3

    move-object/from16 v21, v5

    move-object v5, v6

    move/from16 v27, v8

    move-object v3, v0

    goto/16 :goto_11

    .line 1578
    .restart local v0    # "date":Ljava/lang/String;
    .restart local v10    # "direction":J
    .restart local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    :cond_5
    :try_start_7
    filled-new-array/range {v18 .. v18}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_10

    .line 1582
    :goto_2
    :try_start_8
    sget-object v14, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_e

    move-object/from16 v19, v13

    .end local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v19, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    int-to-long v12, v14

    cmp-long v12, v10, v12

    if-nez v12, :cond_7

    .line 1583
    :try_start_9
    const-string/jumbo v12, "remote_uri"

    .line 1584
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 1583
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 1586
    .local v12, "remoteURI":Ljava/lang/String;
    invoke-static {v12}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v13

    .line 1587
    .local v13, "address":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v20, v0

    .end local v0    # "date":Ljava/lang/String;
    .local v20, "date":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    move-object/from16 v21, v5

    .end local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v21, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_start_a
    const-string/jumbo v5, "parsed address : "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v13}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1588
    const-string v0, "IN"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1591
    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v13, v5, v0

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1595
    invoke-interface/range {v19 .. v19}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v5, 0x1

    if-gt v0, v5, :cond_6

    .line 1596
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "one on one message"

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    invoke-interface/range {v19 .. v19}, Ljava/util/Set;->clear()V

    move-object/from16 v0, v19

    goto :goto_3

    .line 1599
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "group message"

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1600
    move-object/from16 v0, v19

    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v0, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0, v13}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1603
    :goto_3
    nop

    .line 1604
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v5

    .line 1603
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1606
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 1607
    .end local v12    # "remoteURI":Ljava/lang/String;
    .end local v13    # "address":Ljava/lang/String;
    goto :goto_4

    .line 1532
    .end local v0    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v10    # "direction":J
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v20    # "date":Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v29, v3

    move-object v5, v6

    move/from16 v27, v8

    move-object v3, v0

    goto/16 :goto_11

    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :catchall_3
    move-exception v0

    move-object/from16 v21, v5

    move-object/from16 v29, v3

    move-object v5, v6

    move/from16 v27, v8

    move-object v3, v0

    .end local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    goto/16 :goto_11

    .line 1607
    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v0, "date":Ljava/lang/String;
    .restart local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v10    # "direction":J
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_7
    move-object/from16 v20, v0

    move-object/from16 v21, v5

    move-object/from16 v0, v19

    .end local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v0, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v20    # "date":Ljava/lang/String;
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_start_b
    sget-object v5, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v5

    int-to-long v12, v5

    cmp-long v5, v10, v12

    if-nez v5, :cond_21

    .line 1608
    const-string v5, "OUT"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1612
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1614
    const/4 v5, 0x1

    new-array v12, v5, [Ljava/lang/String;

    .line 1616
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v5

    .line 1615
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v13, 0x0

    aput-object v5, v12, v13

    .line 1614
    invoke-virtual {v6, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1623
    :goto_4
    const-string v5, "file-message"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1628
    const-string v5, "imdn_message_id"

    .line 1629
    invoke-interface {v9, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 1628
    invoke-interface {v9, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 1630
    .local v5, "correlationId":Ljava/lang/String;
    sget-object v12, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getChatObjectPairFromCursor :: correlationId : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1631
    iput-object v5, v4, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    .line 1633
    const-string v12, "file_path"

    .line 1634
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 1633
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 1636
    .local v12, "filepath":Ljava/lang/String;
    const-string/jumbo v13, "thumbnail_path"

    .line 1637
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 1636
    invoke-interface {v2, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1638
    .local v13, "thumbfilepath":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v19, v0

    .end local v0    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v5

    .end local v5    # "correlationId":Ljava/lang/String;
    .local v22, "correlationId":Ljava/lang/String;
    const-string v5, "getFtObjectPairFromCursor :: filepath : "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " , thumbnail path: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1640
    const/4 v0, 0x0

    .line 1641
    .local v0, "file":Ljava/io/File;
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_d

    if-nez v5, :cond_8

    .line 1642
    :try_start_c
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    move-object v0, v5

    .line 1644
    :cond_8
    const/4 v5, 0x0

    .line 1645
    .local v5, "thumbfile":Ljava/io/File;
    :try_start_d
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    if-nez v14, :cond_9

    .line 1646
    :try_start_e
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    move-object v5, v14

    .line 1648
    :cond_9
    :try_start_f
    invoke-static {}, Lcom/sec/internal/ims/cmstore/ambs/globalsetting/ATTGlobalVariables;->isAmbsPhaseIV()Z

    move-result v14
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_d

    move-wide/from16 v23, v10

    .end local v10    # "direction":J
    .local v23, "direction":J
    const-string v10, " ,body size: "

    const-string/jumbo v11, "thumbnail filepath : "

    move-object/from16 v25, v4

    .end local v4    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .local v25, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    const-string v4, "content_type"

    move-object/from16 v26, v15

    const-string v15, "attachment;filename=\""

    move/from16 v27, v8

    .end local v8    # "isGroupChat":Z
    .local v27, "isGroupChat":Z
    const-string v8, "file_name"

    move-object/from16 v28, v6

    .end local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .local v28, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    const-string v6, "\""

    if-eqz v14, :cond_15

    .line 1649
    const-string v14, "application/vnd.gsma.rcs-ft-http+xml"

    if-eqz v0, :cond_e

    :try_start_10
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v29
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    if-eqz v29, :cond_e

    .line 1650
    nop

    .line 1651
    move-object/from16 v29, v3

    .end local v3    # "chatId":Ljava/lang/String;
    .local v29, "chatId":Ljava/lang/String;
    :try_start_11
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1650
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_4

    .line 1652
    .local v3, "filename":Ljava/lang/String;
    move-object/from16 v30, v9

    .end local v9    # "cs":Landroid/database/Cursor;
    .local v30, "cs":Landroid/database/Cursor;
    :try_start_12
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1654
    .local v9, "contentDisposition":Ljava/lang/String;
    nop

    .line 1655
    move-object/from16 v37, v3

    .end local v3    # "filename":Ljava/lang/String;
    .local v37, "filename":Ljava/lang/String;
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1654
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1656
    .local v3, "contentType":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v31

    if-nez v31, :cond_a

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v31

    if-eqz v31, :cond_a

    .line 1657
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v31

    move-object/from16 v3, v31

    .line 1659
    :cond_a
    move-object/from16 v38, v10

    sget-object v10, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {v1, v12, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v10

    .line 1660
    .local v10, "data":[B
    if-eqz v10, :cond_c

    move-object/from16 v39, v11

    array-length v11, v10

    if-eqz v11, :cond_d

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_d

    .line 1661
    const/4 v11, 0x0

    .line 1662
    .local v11, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    if-eqz v5, :cond_b

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v31

    if-eqz v31, :cond_b

    .line 1663
    const-string v35, "cid:thumbnail"

    .line 1664
    .local v35, "fileIcon":Ljava/lang/String;
    new-instance v40, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const/16 v36, 0x0

    move-object/from16 v31, v40

    move-object/from16 v32, v9

    move-object/from16 v33, v3

    move-object/from16 v34, v10

    invoke-direct/range {v31 .. v36}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;)V

    move-object/from16 v11, v40

    .line 1665
    .end local v35    # "fileIcon":Ljava/lang/String;
    goto :goto_5

    .line 1666
    :cond_b
    move-object/from16 v31, v11

    .end local v11    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .local v31, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v11, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v11, v9, v3, v10}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1668
    .end local v31    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .restart local v11    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :goto_5
    invoke-interface {v7, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1660
    .end local v11    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_c
    move-object/from16 v39, v11

    .line 1670
    :cond_d
    :goto_6
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    move-object/from16 v31, v3

    .end local v3    # "contentType":Ljava/lang/String;
    .local v31, "contentType":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v32, v9

    .end local v9    # "contentDisposition":Ljava/lang/String;
    .local v32, "contentDisposition":Ljava/lang/String;
    const-string v9, "filepath : "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " , body size: "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    .line 1532
    .end local v0    # "file":Ljava/io/File;
    .end local v5    # "thumbfile":Ljava/io/File;
    .end local v10    # "data":[B
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "thumbfilepath":Ljava/lang/String;
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v20    # "date":Ljava/lang/String;
    .end local v22    # "correlationId":Ljava/lang/String;
    .end local v23    # "direction":J
    .end local v30    # "cs":Landroid/database/Cursor;
    .end local v31    # "contentType":Ljava/lang/String;
    .end local v32    # "contentDisposition":Ljava/lang/String;
    .end local v37    # "filename":Ljava/lang/String;
    .local v9, "cs":Landroid/database/Cursor;
    :catchall_4
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v25

    move-object/from16 v5, v28

    .end local v9    # "cs":Landroid/database/Cursor;
    .restart local v30    # "cs":Landroid/database/Cursor;
    goto/16 :goto_11

    .end local v29    # "chatId":Ljava/lang/String;
    .end local v30    # "cs":Landroid/database/Cursor;
    .local v3, "chatId":Ljava/lang/String;
    .restart local v9    # "cs":Landroid/database/Cursor;
    :catchall_5
    move-exception v0

    move-object/from16 v29, v3

    move-object v3, v0

    move-object/from16 v4, v25

    move-object/from16 v5, v28

    .end local v3    # "chatId":Ljava/lang/String;
    .end local v9    # "cs":Landroid/database/Cursor;
    .restart local v29    # "chatId":Ljava/lang/String;
    .restart local v30    # "cs":Landroid/database/Cursor;
    goto/16 :goto_11

    .line 1649
    .end local v29    # "chatId":Ljava/lang/String;
    .end local v30    # "cs":Landroid/database/Cursor;
    .restart local v0    # "file":Ljava/io/File;
    .restart local v3    # "chatId":Ljava/lang/String;
    .restart local v5    # "thumbfile":Ljava/io/File;
    .restart local v9    # "cs":Landroid/database/Cursor;
    .restart local v12    # "filepath":Ljava/lang/String;
    .restart local v13    # "thumbfilepath":Ljava/lang/String;
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v20    # "date":Ljava/lang/String;
    .restart local v22    # "correlationId":Ljava/lang/String;
    .restart local v23    # "direction":J
    :cond_e
    move-object/from16 v29, v3

    move-object/from16 v30, v9

    move-object/from16 v38, v10

    move-object/from16 v39, v11

    .line 1673
    .end local v3    # "chatId":Ljava/lang/String;
    .end local v9    # "cs":Landroid/database/Cursor;
    .restart local v29    # "chatId":Ljava/lang/String;
    .restart local v30    # "cs":Landroid/database/Cursor;
    :goto_7
    if-eqz v5, :cond_14

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_14

    .line 1674
    nop

    .line 1675
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1674
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1676
    .local v3, "filename":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_f

    .line 1677
    const-string v8, "jpg"

    invoke-static {v8}, Lcom/sec/internal/ims/cmstore/utils/Util;->getRandomFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v3, v8

    .line 1679
    :cond_f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1681
    .local v8, "contentDisposition":Ljava/lang/String;
    nop

    .line 1682
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 1681
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1683
    .local v4, "contentType":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_11

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    .line 1684
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_10

    .line 1685
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    move-object v4, v9

    goto :goto_8

    .line 1687
    :cond_10
    invoke-static {v5}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    move-object v4, v9

    .line 1690
    :cond_11
    :goto_8
    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {v1, v13, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v9

    .line 1691
    .local v9, "data":[B
    if-eqz v9, :cond_13

    array-length v10, v9

    if-eqz v10, :cond_13

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_13

    .line 1692
    const/4 v10, 0x0

    .line 1693
    .local v10, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_12

    .line 1694
    const-string/jumbo v36, "thumbnail"

    .line 1695
    .local v36, "contentId":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "icon;filename=\"thumbnail_"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v32

    .line 1697
    .end local v8    # "contentDisposition":Ljava/lang/String;
    .restart local v32    # "contentDisposition":Ljava/lang/String;
    new-instance v6, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const/16 v35, 0x0

    move-object/from16 v31, v6

    move-object/from16 v33, v4

    move-object/from16 v34, v9

    invoke-direct/range {v31 .. v36}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;Ljava/lang/String;)V

    .line 1698
    .end local v10    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .end local v36    # "contentId":Ljava/lang/String;
    .local v6, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    move-object/from16 v8, v32

    goto :goto_9

    .line 1699
    .end local v6    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .end local v32    # "contentDisposition":Ljava/lang/String;
    .restart local v8    # "contentDisposition":Ljava/lang/String;
    .restart local v10    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_12
    new-instance v6, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v6, v8, v4, v9}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1701
    .end local v10    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .restart local v6    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :goto_9
    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1703
    .end local v6    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_13
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v11, v39

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v14, v38

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    .line 1704
    move-object/from16 v9, v30

    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v8    # "contentDisposition":Ljava/lang/String;
    .end local v9    # "data":[B
    goto/16 :goto_c

    .line 1532
    .end local v0    # "file":Ljava/io/File;
    .end local v5    # "thumbfile":Ljava/io/File;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "thumbfilepath":Ljava/lang/String;
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v20    # "date":Ljava/lang/String;
    .end local v22    # "correlationId":Ljava/lang/String;
    .end local v23    # "direction":J
    :catchall_6
    move-exception v0

    move-object v3, v0

    move-object/from16 v4, v25

    move-object/from16 v5, v28

    move-object/from16 v9, v30

    goto/16 :goto_11

    .line 1673
    .restart local v0    # "file":Ljava/io/File;
    .restart local v5    # "thumbfile":Ljava/io/File;
    .restart local v12    # "filepath":Ljava/lang/String;
    .restart local v13    # "thumbfilepath":Ljava/lang/String;
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v20    # "date":Ljava/lang/String;
    .restart local v22    # "correlationId":Ljava/lang/String;
    .restart local v23    # "direction":J
    :cond_14
    move-object/from16 v9, v30

    goto/16 :goto_c

    .line 1706
    .end local v29    # "chatId":Ljava/lang/String;
    .end local v30    # "cs":Landroid/database/Cursor;
    .local v3, "chatId":Ljava/lang/String;
    .local v9, "cs":Landroid/database/Cursor;
    :cond_15
    move-object/from16 v29, v3

    move-object/from16 v30, v9

    move-object v14, v10

    .end local v3    # "chatId":Ljava/lang/String;
    .end local v9    # "cs":Landroid/database/Cursor;
    .restart local v29    # "chatId":Ljava/lang/String;
    .restart local v30    # "cs":Landroid/database/Cursor;
    if-eqz v0, :cond_18

    :try_start_13
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_18

    .line 1707
    nop

    .line 1708
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1707
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1709
    .local v3, "filename":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1711
    .local v6, "contentDisposition":Ljava/lang/String;
    nop

    .line 1712
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 1711
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1713
    .restart local v4    # "contentType":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {v1, v12, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v8
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 1714
    .local v8, "data":[B
    if-eqz v8, :cond_17

    :try_start_14
    array-length v9, v8

    if-eqz v9, :cond_17

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_16

    goto :goto_a

    .line 1717
    :cond_16
    new-instance v9, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v9, v6, v4, v8}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1718
    .local v9, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    move-object/from16 v9, v30

    goto :goto_b

    .line 1715
    .end local v9    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_17
    :goto_a
    nop

    .line 1726
    move-object/from16 v9, v30

    const/4 v10, 0x0

    .end local v30    # "cs":Landroid/database/Cursor;
    .local v9, "cs":Landroid/database/Cursor;
    invoke-static {v10, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1715
    return-object v10

    .line 1532
    .end local v0    # "file":Ljava/io/File;
    .end local v3    # "filename":Ljava/lang/String;
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v5    # "thumbfile":Ljava/io/File;
    .end local v6    # "contentDisposition":Ljava/lang/String;
    .end local v8    # "data":[B
    .end local v9    # "cs":Landroid/database/Cursor;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "thumbfilepath":Ljava/lang/String;
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v20    # "date":Ljava/lang/String;
    .end local v22    # "correlationId":Ljava/lang/String;
    .end local v23    # "direction":J
    .restart local v30    # "cs":Landroid/database/Cursor;
    :catchall_7
    move-exception v0

    move-object/from16 v9, v30

    move-object v3, v0

    move-object/from16 v4, v25

    move-object/from16 v5, v28

    .end local v30    # "cs":Landroid/database/Cursor;
    .restart local v9    # "cs":Landroid/database/Cursor;
    goto/16 :goto_11

    .line 1706
    .end local v9    # "cs":Landroid/database/Cursor;
    .restart local v0    # "file":Ljava/io/File;
    .restart local v5    # "thumbfile":Ljava/io/File;
    .restart local v12    # "filepath":Ljava/lang/String;
    .restart local v13    # "thumbfilepath":Ljava/lang/String;
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v20    # "date":Ljava/lang/String;
    .restart local v22    # "correlationId":Ljava/lang/String;
    .restart local v23    # "direction":J
    .restart local v30    # "cs":Landroid/database/Cursor;
    :cond_18
    move-object/from16 v9, v30

    .line 1720
    .end local v30    # "cs":Landroid/database/Cursor;
    .restart local v9    # "cs":Landroid/database/Cursor;
    :goto_b
    :try_start_15
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1723
    :goto_c
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    if-nez v3, :cond_19

    .line 1724
    nop

    .line 1726
    const/4 v3, 0x0

    invoke-static {v3, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1724
    return-object v3

    .line 1723
    :cond_19
    const/4 v3, 0x0

    .line 1726
    .end local v0    # "file":Ljava/io/File;
    .end local v5    # "thumbfile":Ljava/io/File;
    .end local v12    # "filepath":Ljava/lang/String;
    .end local v13    # "thumbfilepath":Ljava/lang/String;
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v20    # "date":Ljava/lang/String;
    .end local v22    # "correlationId":Ljava/lang/String;
    .end local v23    # "direction":J
    invoke-static {v3, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1728
    .end local v9    # "cs":Landroid/database/Cursor;
    invoke-static/range {v29 .. v29}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 1729
    move-object/from16 v3, v29

    .end local v29    # "chatId":Ljava/lang/String;
    .local v3, "chatId":Ljava/lang/String;
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSSessionDB(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 1730
    .local v4, "sessionCursor":Landroid/database/Cursor;
    if-eqz v4, :cond_1d

    .line 1731
    :try_start_16
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1732
    const-string v0, "conversation_id"

    .line 1733
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1732
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1734
    .local v0, "conversationId":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getChatObjectPairFromCursor :: conversationId : "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v0, v6, v5
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    move-object/from16 v5, v28

    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .local v5, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :try_start_17
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setConversationId([Ljava/lang/String;)V

    .line 1739
    if-eqz v27, :cond_1e

    .line 1741
    const-string/jumbo v6, "subject"

    .line 1742
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 1741
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 1743
    .local v6, "subject":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getChatObjectPairFromCursor :: subject : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1744
    if-nez v6, :cond_1a

    .line 1745
    const-string v8, ""

    move-object v6, v8

    .line 1747
    :cond_1a
    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v6, v8, v9

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setSubject([Ljava/lang/String;)V

    .line 1750
    const-string v8, "chat_type"

    .line 1751
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 1750
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/sec/internal/ims/im/ChatData$ChatType;->fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v8

    .line 1752
    .local v8, "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getChatObjectPairFromCursor :: chatType : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1753
    sget-object v9, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne v8, v9, :cond_1b

    .line 1754
    filled-new-array/range {v26 .. v26}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setOpenGroup([Ljava/lang/String;)V

    goto :goto_e

    .line 1756
    :cond_1b
    filled-new-array/range {v18 .. v18}, [Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setOpenGroup([Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_8

    goto :goto_e

    .line 1729
    .end local v0    # "conversationId":Ljava/lang/String;
    .end local v6    # "subject":Ljava/lang/String;
    .end local v8    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :catchall_8
    move-exception v0

    move-object v6, v0

    goto :goto_d

    .line 1731
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :cond_1c
    move-object/from16 v5, v28

    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    goto :goto_e

    .line 1729
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :catchall_9
    move-exception v0

    move-object/from16 v5, v28

    move-object v6, v0

    .end local v3    # "chatId":Ljava/lang/String;
    .end local v4    # "sessionCursor":Landroid/database/Cursor;
    .end local v7    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v25    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v27    # "isGroupChat":Z
    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :goto_d
    :try_start_18
    throw v6
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_a

    .line 1761
    .restart local v3    # "chatId":Ljava/lang/String;
    .restart local v4    # "sessionCursor":Landroid/database/Cursor;
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v7    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v25    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v27    # "isGroupChat":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_a
    move-exception v0

    move-object v8, v0

    invoke-static {v6, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v8

    .line 1730
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :cond_1d
    move-object/from16 v5, v28

    .line 1761
    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :cond_1e
    :goto_e
    if-eqz v4, :cond_20

    const/4 v0, 0x0

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_f

    .line 1728
    .end local v3    # "chatId":Ljava/lang/String;
    .end local v4    # "sessionCursor":Landroid/database/Cursor;
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v29    # "chatId":Ljava/lang/String;
    :cond_1f
    move-object/from16 v5, v28

    move-object/from16 v3, v29

    .line 1764
    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v29    # "chatId":Ljava/lang/String;
    .restart local v3    # "chatId":Ljava/lang/String;
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :cond_20
    :goto_f
    invoke-virtual {v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v0

    .line 1765
    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v0, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    move-object/from16 v4, v25

    .end local v25    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .local v4, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    iput-object v0, v4, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 1766
    new-instance v6, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v8, "form-data;name=\"attachments\""

    const-string v9, "multipart/mixed"

    invoke-direct {v6, v8, v9, v7}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1769
    .local v6, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v8, Landroid/util/Pair;

    invoke-direct {v8, v4, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v8

    .line 1532
    .end local v0    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v3    # "chatId":Ljava/lang/String;
    .end local v4    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v6    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .restart local v9    # "cs":Landroid/database/Cursor;
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v25    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v29    # "chatId":Ljava/lang/String;
    :catchall_b
    move-exception v0

    move-object/from16 v4, v25

    move-object/from16 v5, v28

    move-object/from16 v3, v29

    move-object v3, v0

    .end local v25    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v28    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v29    # "chatId":Ljava/lang/String;
    .restart local v3    # "chatId":Ljava/lang/String;
    .restart local v4    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    goto :goto_11

    .line 1619
    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v27    # "isGroupChat":Z
    .local v0, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .local v6, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .local v8, "isGroupChat":Z
    .local v10, "direction":J
    .restart local v16    # "readMessage":I
    .restart local v17    # "readFt":I
    .restart local v20    # "date":Ljava/lang/String;
    :cond_21
    move-object/from16 v19, v0

    move-object v5, v6

    move/from16 v27, v8

    move-wide/from16 v23, v10

    .end local v0    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v8    # "isGroupChat":Z
    .end local v10    # "direction":J
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v23    # "direction":J
    .restart local v27    # "isGroupChat":Z
    :try_start_19
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Unrecognized diretion: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v10, v23

    .end local v23    # "direction":J
    .restart local v10    # "direction":J
    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    .line 1620
    nop

    .line 1726
    const/4 v0, 0x0

    invoke-static {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1620
    return-object v0

    .line 1532
    .end local v10    # "direction":J
    .end local v16    # "readMessage":I
    .end local v17    # "readFt":I
    .end local v19    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v20    # "date":Ljava/lang/String;
    :catchall_c
    move-exception v0

    move-object/from16 v29, v3

    move-object v3, v0

    goto :goto_11

    .end local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v27    # "isGroupChat":Z
    .restart local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v8    # "isGroupChat":Z
    :catchall_d
    move-exception v0

    move-object v5, v6

    move/from16 v27, v8

    move-object/from16 v29, v3

    move-object v3, v0

    .end local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v8    # "isGroupChat":Z
    .restart local v5    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v27    # "isGroupChat":Z
    goto :goto_11

    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v27    # "isGroupChat":Z
    .local v5, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v8    # "isGroupChat":Z
    :catchall_e
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v6

    move/from16 v27, v8

    move-object/from16 v29, v3

    move-object v3, v0

    .end local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v8    # "isGroupChat":Z
    .local v5, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v27    # "isGroupChat":Z
    goto :goto_11

    .end local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v27    # "isGroupChat":Z
    .local v5, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v8    # "isGroupChat":Z
    :catchall_f
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_10

    :catchall_10
    move-exception v0

    :goto_10
    move-object/from16 v21, v5

    move-object v5, v6

    move-object/from16 v29, v3

    move/from16 v27, v8

    move-object v3, v0

    .end local v3    # "chatId":Ljava/lang/String;
    .end local v4    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v5    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v6    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v7    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v8    # "isGroupChat":Z
    .end local v9    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :goto_11
    :try_start_1a
    throw v3
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    .line 1726
    .restart local v4    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .local v5, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v7    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v9    # "cs":Landroid/database/Cursor;
    .restart local v21    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v27    # "isGroupChat":Z
    .restart local v29    # "chatId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_11
    move-exception v0

    move-object v6, v0

    invoke-static {v3, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6
.end method

.method private getMmsObjectFromPduAndAddress(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;
    .locals 17
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 2074
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getMmsObjectFromPduAndAddress"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2075
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    move-object v3, v0

    .line 2078
    .local v3, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-wide v4, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {v1, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querymmsPduBufferDB(J)Landroid/database/Cursor;

    move-result-object v4

    .line 2079
    .local v4, "pduCursor":Landroid/database/Cursor;
    if-eqz v4, :cond_9

    .line 2080
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2082
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v0, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 2084
    const-string/jumbo v0, "read"

    .line 2085
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 2084
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    .line 2086
    .local v0, "read":I
    const-string v5, "msg_box"

    .line 2087
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 2086
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2088
    .local v5, "direction":J
    const-string v7, "\\Flagged"

    const-wide/16 v8, 0x2

    const/4 v10, 0x1

    if-eq v0, v10, :cond_1

    cmp-long v11, v5, v8

    if-nez v11, :cond_0

    goto :goto_0

    .line 2094
    :cond_0
    :try_start_1
    iget-object v11, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    iput-object v7, v11, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    goto :goto_1

    .line 2090
    :cond_1
    :goto_0
    iget-object v11, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v12, "\\Seen"

    filled-new-array {v7, v12}, [Ljava/lang/String;

    move-result-object v7

    iput-object v7, v11, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    .line 2099
    :goto_1
    invoke-static {}, Lcom/sec/internal/ims/cmstore/strategy/CloudMessageStrategyManager;->getStrategy()Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;

    move-result-object v7

    .line 2100
    invoke-interface {v7}, Lcom/sec/internal/ims/cmstore/interfaces/ICloudMessageStrategy;->isMidPrimaryIdForMmsCorrelationId()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v11, "m_id"

    if-eqz v7, :cond_2

    .line 2101
    nop

    .line 2102
    :try_start_2
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 2101
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    goto :goto_2

    .line 2105
    :cond_2
    const-string/jumbo v7, "tr_id"

    .line 2106
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 2105
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2107
    .local v7, "trid":Ljava/lang/String;
    sget-object v12, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getMmsObjectFromPduAndAddress: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v14, ", trid : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2109
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v13, 0x2

    if-le v12, v13, :cond_3

    .line 2110
    invoke-virtual {v7, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    goto :goto_2

    .line 2112
    :cond_3
    nop

    .line 2113
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 2112
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    .line 2116
    .end local v7    # "trid":Ljava/lang/String;
    :goto_2
    const/4 v7, 0x0

    .line 2117
    .local v7, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v11, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 2119
    .local v11, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    iget-object v12, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v13, Ljava/util/Date;

    const-string v14, "date"

    .line 2120
    invoke-interface {v4, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 2119
    invoke-interface {v4, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v12, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    .line 2121
    .local v12, "date":Ljava/lang/String;
    new-array v13, v10, [Ljava/lang/String;

    const/4 v14, 0x0

    aput-object v12, v13, v14

    invoke-virtual {v11, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 2125
    iget-wide v14, v2, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {v1, v14, v15}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getAddrFromPduId(J)Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;

    move-result-object v14

    .line 2127
    .local v14, "participants":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;
    const-wide/16 v15, 0x1

    cmp-long v15, v5, v15

    if-nez v15, :cond_4

    .line 2128
    const-string v8, "IN"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 2132
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mFrom:Ljava/util/Set;

    iget-object v9, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mFrom:Ljava/util/Set;

    .line 2133
    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    .line 2132
    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 2135
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    .line 2136
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v9

    .line 2135
    invoke-direct {v1, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2137
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    iget-object v9, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    goto :goto_3

    .line 2139
    :cond_4
    cmp-long v8, v5, v8

    if-nez v8, :cond_8

    .line 2140
    const-string v8, "OUT"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 2144
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    if-eqz v8, :cond_5

    .line 2145
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    iget-object v9, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mTo:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 2146
    :cond_5
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mBcc:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    if-eqz v8, :cond_6

    .line 2147
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mBcc:Ljava/util/Set;

    iget-object v9, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mBcc:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setBCC([Ljava/lang/String;)V

    .line 2148
    :cond_6
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mCc:Ljava/util/Set;

    invoke-interface {v8}, Ljava/util/Set;->size()I

    move-result v8

    if-eqz v8, :cond_7

    .line 2149
    iget-object v8, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mCc:Ljava/util/Set;

    iget-object v9, v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;->mCc:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->size()I

    move-result v9

    new-array v9, v9, [Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCC([Ljava/lang/String;)V

    .line 2150
    :cond_7
    new-array v8, v10, [Ljava/lang/String;

    .line 2151
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v9

    .line 2150
    invoke-direct {v1, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v13, 0x0

    aput-object v9, v8, v13

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 2154
    :cond_8
    :goto_3
    const-string v8, "no"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V

    .line 2158
    new-array v8, v10, [Ljava/lang/String;

    sget-object v9, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTMessageContextValues;->multiMediaMessage:Ljava/lang/String;

    const/4 v10, 0x0

    aput-object v9, v8, v10

    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 2162
    invoke-virtual {v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v8

    move-object v7, v8

    .line 2163
    iput-object v7, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 2078
    .end local v0    # "read":I
    .end local v5    # "direction":J
    .end local v7    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v11    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v12    # "date":Ljava/lang/String;
    .end local v14    # "participants":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation$MmsParticipant;
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v3    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v4    # "pduCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2166
    .restart local v3    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v4    # "pduCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_9
    :goto_4
    const/4 v0, 0x0

    if-eqz v4, :cond_a

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2168
    .end local v4    # "pduCursor":Landroid/database/Cursor;
    :cond_a
    iget-object v4, v3, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 2169
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "getMmsObjectFromPduAndAddress: correlation id is empty!!!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2170
    return-object v0

    .line 2173
    :cond_b
    return-object v3
.end method

.method private getMmsPartHttpPayloadFromCursor(Landroid/database/Cursor;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .locals 13
    .param p1, "cursor"    # Landroid/database/Cursor;

    .line 2177
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getMmsPartHttpPayloadFromCursor"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2180
    .local v0, "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_7

    .line 2181
    move-object v2, p1

    .line 2182
    .local v2, "cs":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2184
    :cond_0
    const-string v3, "_id"

    .line 2185
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 2184
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 2186
    .local v3, "id":Ljava/lang/String;
    const-string v4, "ct"

    .line 2187
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 2186
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 2188
    .local v4, "contentType":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMmsPartHttpPayloadFromCursor id: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2189
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMmsPartHttpPayloadFromCursor contentType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2191
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 2192
    goto/16 :goto_1

    .line 2194
    :cond_1
    const-string v5, "_data"

    .line 2195
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 2194
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 2196
    .local v5, "filePath":Ljava/lang/String;
    const/4 v6, 0x0

    .line 2197
    .local v6, "data":[B
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2198
    const-string/jumbo v7, "text"

    .line 2199
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 2198
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2200
    .local v7, "text":Ljava/lang/String;
    if-eqz v7, :cond_2

    .line 2201
    invoke-virtual {v7}, Ljava/lang/String;->getBytes()[B

    move-result-object v8

    move-object v6, v8

    .line 2203
    .end local v7    # "text":Ljava/lang/String;
    :cond_2
    goto :goto_0

    .line 2204
    :cond_3
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-direct {p0, v7, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getDataFromPartFile(J)[B

    move-result-object v7

    move-object v6, v7

    .line 2207
    :goto_0
    if-nez v6, :cond_4

    .line 2208
    goto :goto_1

    .line 2211
    :cond_4
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getMmsPartHttpPayloadFromCursor data size: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v9, v6

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2212
    const-string v7, "cl"

    .line 2213
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 2212
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 2214
    .local v7, "filename":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getMmsPartHttpPayloadFromCursor filename: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2215
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "attachment;filename=\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2218
    .local v8, "contentDisposition":Ljava/lang/String;
    new-instance v9, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v9, v8, v4, v6}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 2219
    .local v9, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getMmsPartHttpPayloadFromCursor HttpPostBody one attachment: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2221
    invoke-virtual {v9}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2219
    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2222
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2224
    .end local v3    # "id":Ljava/lang/String;
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v5    # "filePath":Ljava/lang/String;
    .end local v6    # "data":[B
    .end local v7    # "filename":Ljava/lang/String;
    .end local v8    # "contentDisposition":Ljava/lang/String;
    .end local v9    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :goto_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 2226
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_5

    .line 2227
    nop

    .line 2237
    invoke-static {v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2227
    return-object v1

    .line 2230
    :cond_5
    :try_start_1
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v4, "form-data;name=\"attachments\""

    const-string v5, "multipart/mixed"

    invoke-direct {v3, v4, v5, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 2233
    .local v3, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getMmsPartHttpPayloadFromCursor HttpPostBody: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2234
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2233
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2235
    nop

    .line 2237
    invoke-static {v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 2235
    return-object v3

    .line 2237
    .end local v3    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :cond_6
    invoke-static {v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_2

    .line 2181
    :catchall_0
    move-exception v1

    .end local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v2    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2237
    .restart local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v2    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_1
    move-exception v3

    invoke-static {v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    .line 2239
    .end local v2    # "cs":Landroid/database/Cursor;
    :cond_7
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getMmsPartHttpPayloadFromCursor:: cursor is NULL!!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2240
    return-object v1
.end method

.method private getSlmObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;
    .locals 21
    .param p1, "cursor"    # Landroid/database/Cursor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/Cursor;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/sec/internal/omanetapi/nms/data/Object;",
            "Lcom/sec/internal/ims/util/httpclient/HttpPostBody;",
            ">;"
        }
    .end annotation

    .line 1777
    move-object/from16 v1, p0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1778
    return-object v0

    .line 1781
    :cond_0
    new-instance v2, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v2}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 1783
    .local v2, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    const/4 v3, 0x0

    .line 1784
    .local v3, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v4, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 1785
    .local v4, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1787
    .local v5, "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    move-object/from16 v6, p1

    .line 1788
    .local v6, "cs":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-nez v7, :cond_1

    .line 1789
    nop

    .line 1917
    invoke-static {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1789
    return-object v0

    .line 1791
    :cond_1
    :try_start_1
    const-string v7, "chat_id"

    .line 1792
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 1791
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1793
    .local v7, "chatId":Ljava/lang/String;
    const-string v8, "direction"

    .line 1794
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 1793
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    int-to-long v8, v8

    .line 1795
    .local v8, "direction":J
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "getSlmObjectPairFromCursor :: direction : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1797
    new-instance v10, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v10}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v10, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 1798
    const-string/jumbo v10, "status"

    .line 1799
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 1798
    invoke-interface {v6, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    .line 1800
    .local v10, "readMessage":I
    const-string v11, "ft_status"

    .line 1801
    invoke-interface {v6, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 1800
    invoke-interface {v6, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 1802
    .local v11, "readFt":I
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const-string v13, "\\Flagged"

    if-eq v10, v12, :cond_3

    :try_start_2
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1803
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/MessageBase$Status;->getId()I

    move-result v12

    if-eq v11, v12, :cond_3

    sget-object v12, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1804
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v12

    int-to-long v14, v12

    cmp-long v12, v8, v14

    if-nez v12, :cond_2

    goto :goto_0

    .line 1809
    :cond_2
    iget-object v12, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1787
    .end local v7    # "chatId":Ljava/lang/String;
    .end local v8    # "direction":J
    .end local v10    # "readMessage":I
    .end local v11    # "readFt":I
    :catchall_0
    move-exception v0

    move-object/from16 v16, v3

    move-object v3, v0

    goto/16 :goto_8

    .line 1805
    .restart local v7    # "chatId":Ljava/lang/String;
    .restart local v8    # "direction":J
    .restart local v10    # "readMessage":I
    .restart local v11    # "readFt":I
    :cond_3
    :goto_0
    :try_start_3
    iget-object v12, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v14, "\\Seen"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13

    iput-object v13, v12, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    .line 1814
    :goto_1
    iget-object v12, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v13, Ljava/util/Date;

    const-string v14, "inserted_timestamp"

    .line 1815
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 1814
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v12, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    .line 1816
    .local v12, "date":Ljava/lang/String;
    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/String;

    const/4 v15, 0x0

    aput-object v12, v14, v15

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 1820
    sget-object v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getSlmObjectPairFromCursor :: date : "

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v14, v13}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1822
    invoke-direct {v1, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getAddrFromPatifipantTable(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 1823
    .local v13, "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v13, :cond_4

    .line 1824
    nop

    .line 1917
    invoke-static {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1824
    return-object v0

    .line 1826
    :cond_4
    :try_start_4
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/4 v15, 0x1

    if-le v14, v15, :cond_5

    .line 1827
    :try_start_5
    const-string/jumbo v14, "yes"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 1831
    :cond_5
    :try_start_6
    const-string v14, "no"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V

    .line 1835
    :goto_2
    sget-object v14, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v14

    int-to-long v14, v14

    cmp-long v14, v8, v14

    if-nez v14, :cond_7

    .line 1836
    const-string/jumbo v14, "remote_uri"

    .line 1837
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 1836
    invoke-interface {v6, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 1839
    .local v14, "remoteURI":Ljava/lang/String;
    invoke-static {v14}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v15

    .line 1840
    .local v15, "address":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object/from16 v16, v3

    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v16, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v10

    .end local v10    # "readMessage":I
    .local v17, "readMessage":I
    const-string/jumbo v10, "parsed address : "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v15}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1841
    const-string v0, "IN"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1844
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object v15, v3, v0

    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1848
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v3, 0x1

    if-gt v0, v3, :cond_6

    .line 1849
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "one on one message"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1850
    invoke-interface {v13}, Ljava/util/Set;->clear()V

    goto :goto_3

    .line 1852
    :cond_6
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "group message"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1853
    invoke-interface {v13, v15}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1856
    :goto_3
    nop

    .line 1857
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 1856
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v13, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1859
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1860
    .end local v14    # "remoteURI":Ljava/lang/String;
    .end local v15    # "address":Ljava/lang/String;
    goto :goto_4

    .end local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v17    # "readMessage":I
    .restart local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v10    # "readMessage":I
    :cond_7
    move-object/from16 v16, v3

    move/from16 v17, v10

    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v10    # "readMessage":I
    .restart local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v17    # "readMessage":I
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    int-to-long v14, v0

    cmp-long v0, v8, v14

    if-nez v0, :cond_10

    .line 1861
    const-string v0, "OUT"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1865
    invoke-interface {v13}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1867
    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    .line 1869
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v0

    .line 1868
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x0

    aput-object v0, v3, v10

    .line 1867
    invoke-virtual {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1876
    :goto_4
    const-string/jumbo v0, "standalone-message"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1881
    const-string v0, "imdn_message_id"

    .line 1882
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1881
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1883
    .local v0, "correlationId":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "getChatObjectPairFromCursor :: correlationId : "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1885
    iput-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    .line 1887
    const-string v3, "file_path"

    .line 1888
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1887
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 1889
    .local v3, "filepath":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "getSlmObjectPairFromCursor :: filepath : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v10, v14}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1890
    const-string v10, "body"

    invoke-interface {v6, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v6, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1891
    .local v10, "body":Ljava/lang/String;
    sget-object v14, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v0

    .end local v0    # "correlationId":Ljava/lang/String;
    .local v18, "correlationId":Ljava/lang/String;
    const-string v0, "getSlmObjectPairFromCursor :: body : "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1893
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-eqz v0, :cond_8

    .line 1894
    nop

    .line 1917
    const/4 v0, 0x0

    invoke-static {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1894
    return-object v0

    .line 1897
    :cond_8
    :try_start_8
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1898
    new-instance v0, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v14, "form-data;name=\"attachments\";filename=\"sms.txt\""

    const-string/jumbo v15, "text/plain"

    invoke-direct {v0, v14, v15, v10}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1902
    .local v0, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1903
    nop

    .end local v0    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    goto :goto_6

    :cond_9
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 1904
    const-string v0, "file_name"

    .line 1905
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1904
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1906
    .local v0, "filename":Ljava/lang/String;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "attachment;name=file;filename=\""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, "\""

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1908
    .local v14, "contentDisposition":Ljava/lang/String;
    const-string v15, "content_type"

    .line 1909
    invoke-interface {v6, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 1908
    invoke-interface {v6, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    .line 1910
    .local v15, "contentType":Ljava/lang/String;
    move-object/from16 v19, v0

    .end local v0    # "filename":Ljava/lang/String;
    .local v19, "filename":Ljava/lang/String;
    sget-object v0, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->None:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {v1, v3, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v0

    .line 1911
    .local v0, "data":[B
    if-eqz v0, :cond_b

    move-object/from16 v20, v3

    .end local v3    # "filepath":Ljava/lang/String;
    .local v20, "filepath":Ljava/lang/String;
    array-length v3, v0

    if-eqz v3, :cond_c

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_5

    .line 1914
    :cond_a
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v3, v14, v15, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 1915
    .local v3, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_6

    .line 1911
    .end local v20    # "filepath":Ljava/lang/String;
    .local v3, "filepath":Ljava/lang/String;
    :cond_b
    move-object/from16 v20, v3

    .line 1912
    .end local v3    # "filepath":Ljava/lang/String;
    .restart local v20    # "filepath":Ljava/lang/String;
    :cond_c
    :goto_5
    nop

    .line 1917
    const/4 v3, 0x0

    invoke-static {v3, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1912
    return-object v3

    .line 1903
    .end local v0    # "data":[B
    .end local v14    # "contentDisposition":Ljava/lang/String;
    .end local v15    # "contentType":Ljava/lang/String;
    .end local v19    # "filename":Ljava/lang/String;
    .end local v20    # "filepath":Ljava/lang/String;
    .restart local v3    # "filepath":Ljava/lang/String;
    :cond_d
    move-object/from16 v20, v3

    .line 1917
    .end local v3    # "filepath":Ljava/lang/String;
    .end local v8    # "direction":J
    .end local v10    # "body":Ljava/lang/String;
    .end local v11    # "readFt":I
    .end local v12    # "date":Ljava/lang/String;
    .end local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v17    # "readMessage":I
    .end local v18    # "correlationId":Ljava/lang/String;
    :goto_6
    const/4 v0, 0x0

    invoke-static {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1919
    .end local v6    # "cs":Landroid/database/Cursor;
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 1920
    invoke-direct {v1, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSSessionDB(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 1921
    .local v3, "sessionCursor":Landroid/database/Cursor;
    if-eqz v3, :cond_e

    .line 1922
    :try_start_9
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1923
    const-string v0, "conversation_id"

    .line 1924
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 1923
    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1925
    .local v0, "conversationId":Ljava/lang/String;
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getChatObjectPairFromCursor :: conversationId : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1927
    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v0, v6, v8

    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setConversationId([Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_7

    .line 1920
    .end local v0    # "conversationId":Ljava/lang/String;
    :catchall_1
    move-exception v0

    move-object v6, v0

    .end local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v3    # "sessionCursor":Landroid/database/Cursor;
    .end local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v7    # "chatId":Ljava/lang/String;
    .end local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :try_start_a
    throw v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 1932
    .restart local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v3    # "sessionCursor":Landroid/database/Cursor;
    .restart local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v7    # "chatId":Ljava/lang/String;
    .restart local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_2
    move-exception v0

    move-object v8, v0

    invoke-static {v6, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v8

    :cond_e
    :goto_7
    if-eqz v3, :cond_f

    const/4 v0, 0x0

    invoke-static {v0, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1935
    .end local v3    # "sessionCursor":Landroid/database/Cursor;
    :cond_f
    invoke-virtual {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v0

    .line 1936
    .end local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v0, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    iput-object v0, v2, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 1938
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v6, "form-data;name=\"attachments\""

    const-string v8, "multipart/mixed"

    invoke-direct {v3, v6, v8, v5}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 1941
    .local v3, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v6, Landroid/util/Pair;

    invoke-direct {v6, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v6

    .line 1872
    .end local v0    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v3    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .restart local v6    # "cs":Landroid/database/Cursor;
    .restart local v8    # "direction":J
    .restart local v11    # "readFt":I
    .restart local v12    # "date":Ljava/lang/String;
    .restart local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .restart local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v17    # "readMessage":I
    :cond_10
    :try_start_b
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Unrecognized diretion: "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 1873
    nop

    .line 1917
    const/4 v0, 0x0

    invoke-static {v0, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1873
    return-object v0

    .line 1787
    .end local v7    # "chatId":Ljava/lang/String;
    .end local v8    # "direction":J
    .end local v11    # "readFt":I
    .end local v12    # "date":Ljava/lang/String;
    .end local v13    # "participants":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v17    # "readMessage":I
    :catchall_3
    move-exception v0

    move-object v3, v0

    goto :goto_8

    .end local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .local v3, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :catchall_4
    move-exception v0

    move-object/from16 v16, v3

    move-object v3, v0

    .end local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v3    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v6    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "cursor":Landroid/database/Cursor;
    :goto_8
    :try_start_c
    throw v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 1917
    .restart local v2    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v4    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v5    # "multibody":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v6    # "cs":Landroid/database/Cursor;
    .restart local v16    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "cursor":Landroid/database/Cursor;
    :catchall_5
    move-exception v0

    move-object v7, v0

    invoke-static {v3, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v7
.end method

.method private getVvmGreetingBodyFromDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .locals 12
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 839
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVvmGreetingBodyFromDB"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 841
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 843
    .local v0, "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmGreetingBufferDB(J)Landroid/database/Cursor;

    move-result-object v1

    .line 844
    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 845
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 848
    :cond_0
    const-string v3, "filepath"

    .line 849
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 848
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 850
    .local v3, "filePath":Ljava/lang/String;
    if-nez v3, :cond_1

    .line 851
    goto/16 :goto_0

    .line 854
    :cond_1
    sget-object v4, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;->Base64:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFileContentInBytes(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$PayloadEncoding;)[B

    move-result-object v4

    .line 856
    .local v4, "data":[B
    if-nez v4, :cond_2

    .line 857
    goto/16 :goto_0

    .line 860
    :cond_2
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getVvmGreetingBodyFromDB data size: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 862
    const-string v5, "fileName"

    .line 863
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 862
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 864
    .local v5, "filename":Ljava/lang/String;
    if-nez v5, :cond_3

    .line 865
    const/16 v6, 0x2f

    invoke-virtual {v3, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    move-object v5, v6

    .line 867
    :cond_3
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getVvmGreetingBodyFromDB filename: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    const-string v6, "mimeType"

    .line 869
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 868
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 870
    .local v6, "contentType":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "getVvmGreetingBodyFromDB contentType: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 871
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 872
    goto :goto_0

    .line 874
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "attachment;filename=\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\""

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 877
    .local v7, "contentDisposition":Ljava/lang/String;
    new-instance v8, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    invoke-direct {v8, v7, v6, v4}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;[B)V

    .line 878
    .local v8, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    const-string v9, "base64"

    invoke-virtual {v8, v9}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->setContentTransferEncoding(Ljava/lang/String;)V

    .line 880
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getVvmGreetingBodyFromDB HttpPostBody one attachment: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 882
    invoke-virtual {v8}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 880
    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 883
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 885
    .end local v3    # "filePath":Ljava/lang/String;
    .end local v4    # "data":[B
    .end local v5    # "filename":Ljava/lang/String;
    .end local v6    # "contentType":Ljava/lang/String;
    .end local v7    # "contentDisposition":Ljava/lang/String;
    .end local v8    # "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 887
    new-instance v3, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v4, "form-data;name=\"attachments\""

    const-string v5, "multipart/mixed"

    invoke-direct {v3, v4, v5, v0}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 890
    .local v3, "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getVvmGreetingBodyFromDB HttpPostBody: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 891
    invoke-virtual {v3}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 890
    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 892
    nop

    .line 895
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 892
    return-object v3

    .line 843
    .end local v3    # "rel":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    :catchall_0
    move-exception v2

    .end local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 895
    .restart local v0    # "multipart":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_5
    if-eqz v1, :cond_6

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 896
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getVvmGreetingBodyFromDB:: cursor is NULL!!"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 897
    return-object v2
.end method

.method private getVvmObjectFromDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;
    .locals 10
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 765
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVvmObjectFromDB"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 766
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 769
    .local v0, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmGreetingBufferDB(J)Landroid/database/Cursor;

    move-result-object v1

    .line 770
    .local v1, "vvmCursor":Landroid/database/Cursor;
    if-eqz v1, :cond_6

    .line 771
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 773
    new-instance v2, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v2}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v2, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 775
    iget-object v2, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v3, "$CNS-Greeting-On"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    .line 779
    const/4 v2, 0x0

    .line 780
    .local v2, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v3, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 782
    .local v3, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    iget-object v4, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 783
    .local v4, "date":Ljava/lang/String;
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 787
    new-array v6, v5, [Ljava/lang/String;

    .line 788
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/Util;->generateHash()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    .line 787
    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageId([Ljava/lang/String;)V

    .line 791
    const-string v6, "1.0"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMimeVersion([Ljava/lang/String;)V

    .line 794
    const-string v6, "greetingtype"

    .line 795
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 794
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 797
    .local v6, "greetingType":I
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Name:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_0

    .line 798
    const-string/jumbo v8, "voice-signature"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 801
    :cond_0
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Custom:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_1

    .line 802
    const-string v8, "normal-greeting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 805
    :cond_1
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Busy:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_2

    .line 806
    const-string v8, "busy-greeting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 809
    :cond_2
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->ExtendAbsence:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_3

    .line 810
    const-string v8, "extended-absence-greeting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 813
    :cond_3
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Fun:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_4

    .line 814
    const-string v8, "fun-greeting"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 817
    :cond_4
    sget-object v8, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Default:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    invoke-virtual {v8}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->getId()I

    move-result v8

    if-ne v8, v6, :cond_5

    .line 818
    const-string v8, ""

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setGreetingType([Ljava/lang/String;)V

    goto :goto_0

    .line 822
    :cond_5
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v9, "no greeting type is set in DB, error"

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 825
    :goto_0
    const-string v8, "duration"

    .line 826
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 825
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 827
    .local v8, "duration":I
    new-array v5, v5, [Ljava/lang/String;

    .line 828
    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v5, v7

    .line 827
    invoke-virtual {v3, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setContentDuration([Ljava/lang/String;)V

    .line 830
    invoke-virtual {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v5

    move-object v2, v5

    .line 831
    iput-object v2, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 769
    .end local v2    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v3    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v4    # "date":Ljava/lang/String;
    .end local v6    # "greetingType":I
    .end local v8    # "duration":I
    :catchall_0
    move-exception v2

    .end local v0    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v1    # "vvmCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 834
    .restart local v0    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v1    # "vvmCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_6
    :goto_1
    if-eqz v1, :cond_7

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 835
    .end local v1    # "vvmCursor":Landroid/database/Cursor;
    :cond_7
    return-object v0
.end method

.method private queryAddrBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2003
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryAddrBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "mmsaddrmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2006
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryCallLogDataBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2308
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryCallLogDataBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "calllog"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2312
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryFaxBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2348
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryFaxBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "faxmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2352
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryPartsBufferDBUsingPartBufferId(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2025
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryPartsBufferDBUsingPartBufferId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2026
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "mmspartmessages_partid"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2028
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryPartsBufferDBUsingPduBufferId(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2014
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryPartsBufferDBUsingPduBufferId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2015
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "mmspartmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2017
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryRCSMessageDBUsingImdn(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7
    .param p1, "imdnId"    # Ljava/lang/String;

    .line 2403
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSMessageDBUsingId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "rcsmessageimdn"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2407
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2395
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSMessageDBUsingRowId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "rcsmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2399
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryRCSNotificationDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2372
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSNotificationDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2373
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "notification"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2376
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryRCSParticipantDB(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2380
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSParticipantDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "rcsparticipants"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2383
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryRCSSessionDB(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 7
    .param p1, "chatId"    # Ljava/lang/String;

    .line 2387
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryRCSSessionDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2388
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "rcssession"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2391
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private querySMSBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2356
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySMSBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "smsmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2360
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private querySummaryDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2364
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querySummaryDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2365
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "summarytable"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2368
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryVvmDataBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2316
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryVvmDataBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vvmmessages"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2320
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryVvmGreetingBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2340
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryVvmGreetingBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vvmgreeting"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2344
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryVvmPinBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2324
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryVvmPinBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vvmpin"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2328
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryVvmProfileBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2332
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryVvmProfileBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2333
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "vvmprofile"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2336
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private querymmsPduBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 1995
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "querymmsPduBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1996
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "mmspdumessage"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1999
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method

.method private queryrcsMessageBufferDB(J)Landroid/database/Cursor;
    .locals 7
    .param p1, "rowId"    # J

    .line 2032
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "queryrcsMessageBufferDB: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2033
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "rcschatmessage"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 2036
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public getAllPayloadUrlFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 7
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 622
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getAllPayloadUrlFromRCSBufDb()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 625
    .local v0, "rowId":J
    const-string v2, ""

    .line 626
    .local v2, "payloadpartUrl":Ljava/lang/String;
    const-string v3, ""

    .line 627
    .local v3, "payloadUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;

    move-result-object v4

    .line 628
    .local v4, "rcsCursor":Landroid/database/Cursor;
    if-eqz v4, :cond_0

    .line 629
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 630
    const-string/jumbo v5, "payloadpartFull"

    .line 631
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 630
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 632
    const-string/jumbo v5, "payloadurl"

    .line 633
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 632
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .line 634
    const-string/jumbo v5, "payloadpartThumb"

    .line 635
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 634
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mPayloadThumbnailUrl:Ljava/lang/String;

    .line 636
    const-string/jumbo v5, "payloadpartThumb_filename"

    .line 637
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 636
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mFTThumbnailFileName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 627
    :catchall_0
    move-exception v5

    .end local v0    # "rowId":J
    .end local v2    # "payloadpartUrl":Ljava/lang/String;
    .end local v3    # "payloadUrl":Ljava/lang/String;
    .end local v4    # "rcsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 640
    .restart local v0    # "rowId":J
    .restart local v2    # "payloadpartUrl":Ljava/lang/String;
    .restart local v3    # "payloadUrl":Ljava/lang/String;
    .restart local v4    # "rcsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v6

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 641
    .end local v4    # "rcsCursor":Landroid/database/Cursor;
    :cond_1
    iget-object v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mPayloadThumbnailUrl:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 642
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v5, "FT download with thumbnail"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 643
    const/4 v4, 0x1

    iput-boolean v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mIsFTThumbnail:Z

    .line 646
    :cond_2
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v4
.end method

.method public getCallLogObjectIdFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 548
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 550
    .local v0, "rowId":J
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryCallLogDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v2

    .line 551
    .local v2, "cursor":Landroid/database/Cursor;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 552
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 553
    const-string/jumbo v5, "res_url"

    .line 554
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 553
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 556
    .local v5, "id":Ljava/lang/String;
    if-nez v5, :cond_0

    .line 557
    nop

    .line 563
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 557
    return-object v3

    .line 560
    :cond_0
    const/16 v3, 0x2f

    :try_start_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 563
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 560
    return-object v3

    .line 550
    .end local v5    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 563
    .restart local v0    # "rowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 564
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public getFaxObjectIdFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 507
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 509
    .local v0, "rowId":J
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v2

    .line 510
    .local v2, "cursor":Landroid/database/Cursor;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 511
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 512
    const-string/jumbo v5, "res_url"

    .line 513
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 512
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 515
    .local v5, "id":Ljava/lang/String;
    if-nez v5, :cond_0

    .line 516
    nop

    .line 522
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 516
    return-object v3

    .line 519
    :cond_0
    const/16 v3, 0x2f

    :try_start_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 522
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 519
    return-object v3

    .line 509
    .end local v5    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 522
    .restart local v0    # "rowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 523
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public getFaxObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 3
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

    .line 1053
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getFaxObjectPairFromCursor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1054
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFaxObjectFromBufferDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;

    move-result-object v0

    .line 1055
    .local v0, "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFaxHttpPayloadFromCursor(Landroid/database/Cursor;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v1

    .line 1056
    .local v1, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1059
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    return-object v2
.end method

.method public getFaxpayLoadUrlFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 528
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 529
    .local v0, "rowId":J
    const/4 v2, 0x0

    .line 531
    .local v2, "payloadUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v3

    .line 532
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 533
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 534
    const-string/jumbo v5, "payloadurl"

    .line 535
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 534
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 537
    if-nez v2, :cond_0

    .line 538
    const-string v5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 542
    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 538
    return-object v5

    .line 531
    :catchall_0
    move-exception v4

    .end local v0    # "rowId":J
    .end local v2    # "payloadUrl":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 542
    .restart local v0    # "rowId":J
    .restart local v2    # "payloadUrl":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_0
    if-eqz v3, :cond_1

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 543
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method

.method public getImdnObjectPair(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 16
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

    .line 1065
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 1066
    .local v2, "hasError":Z
    const/4 v3, 0x0

    .line 1067
    .local v3, "imdnId":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1068
    .local v4, "opUri":Ljava/lang/String;
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    move-object v5, v0

    .line 1071
    .local v5, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    const/4 v6, 0x0

    .line 1072
    .local v6, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v0, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    move-object v7, v0

    .line 1074
    .local v7, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    const-string v0, "imdn-message"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1079
    move-object/from16 v8, p1

    iget-wide v9, v8, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {v1, v9, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSNotificationDB(J)Landroid/database/Cursor;

    move-result-object v9

    .line 1080
    .local v9, "notificationCursor":Landroid/database/Cursor;
    const/4 v0, 0x0

    const/4 v10, 0x1

    if-eqz v9, :cond_0

    .line 1081
    :try_start_0
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_0

    .line 1082
    const-string v11, "imdn_id"

    .line 1083
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 1082
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    move-object v3, v11

    .line 1084
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "getImdnObjectPairFromCursor :: ImdnID : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    iput-object v3, v5, Lcom/sec/internal/omanetapi/nms/data/Object;->correlationId:Ljava/lang/String;

    .line 1087
    new-array v11, v10, [Ljava/lang/String;

    aput-object v3, v11, v0

    invoke-virtual {v7, v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionOriginalMessageID([Ljava/lang/String;)V

    .line 1091
    const-string/jumbo v11, "sender_uri"

    .line 1092
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 1091
    invoke-interface {v9, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    move-object v4, v11

    .line 1093
    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v11

    move-object v4, v11

    .line 1094
    sget-object v11, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v13, "parsed opUri : "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1079
    :catchall_0
    move-exception v0

    move-object v10, v4

    move-object v4, v3

    move-object v3, v0

    .end local v2    # "hasError":Z
    .end local v3    # "imdnId":Ljava/lang/String;
    .end local v4    # "opUri":Ljava/lang/String;
    .end local v5    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v6    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v7    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v9    # "notificationCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1097
    .restart local v2    # "hasError":Z
    .local v4, "imdnId":Ljava/lang/String;
    .restart local v5    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v6    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v7    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v9    # "notificationCursor":Landroid/database/Cursor;
    .local v10, "opUri":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v0

    move-object v11, v0

    invoke-static {v3, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v11

    .end local v10    # "opUri":Ljava/lang/String;
    .restart local v3    # "imdnId":Ljava/lang/String;
    .local v4, "opUri":Ljava/lang/String;
    :cond_0
    :goto_0
    const/4 v11, 0x0

    if-eqz v9, :cond_1

    invoke-static {v11, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1099
    .end local v9    # "notificationCursor":Landroid/database/Cursor;
    :cond_1
    invoke-direct {v1, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingImdn(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 1100
    .local v9, "rcsCursor":Landroid/database/Cursor;
    if-eqz v9, :cond_5

    .line 1101
    :try_start_2
    invoke-interface {v9}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v12

    if-eqz v12, :cond_5

    .line 1103
    const-string v12, "notification_status"

    .line 1104
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    .line 1103
    invoke-interface {v9, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 1106
    .local v12, "notificationStatus":I
    sget-object v13, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v13

    if-ne v13, v12, :cond_2

    .line 1107
    const-string v13, "delivery"

    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionType([Ljava/lang/String;)V

    .line 1110
    const-string v13, "delivered"

    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionStatus([Ljava/lang/String;)V

    goto :goto_1

    .line 1113
    :cond_2
    sget-object v13, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v13

    if-ne v13, v12, :cond_3

    .line 1114
    const-string v13, "display"

    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionType([Ljava/lang/String;)V

    .line 1117
    const-string v13, "displayed"

    filled-new-array {v13}, [Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionStatus([Ljava/lang/String;)V

    goto :goto_1

    .line 1121
    :cond_3
    const/4 v2, 0x1

    .line 1122
    sget-object v13, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "getImdnObjectPairFromCursor :: notificationStatus : "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " NotSupported"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1126
    :goto_1
    new-instance v13, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v13}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v13, v5, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 1128
    iget-object v13, v5, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v14, "\\Flagged"

    const-string v15, "\\Seen"

    filled-new-array {v14, v15}, [Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    .line 1132
    const-string v13, "direction"

    .line 1133
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v13

    .line 1132
    invoke-interface {v9, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13

    int-to-long v13, v13

    .line 1134
    .local v13, "direction":J
    sget-object v15, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "getImdnObjectPairFromCursor :: direction : "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    int-to-long v10, v0

    cmp-long v0, v13, v10

    if-nez v0, :cond_4

    .line 1137
    const/4 v2, 0x1

    .line 1138
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "getImdnObjectPairFromCursor :: ori-direction : "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "NotSupported"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 1140
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v0

    int-to-long v10, v0

    cmp-long v0, v13, v10

    if-nez v0, :cond_5

    .line 1141
    const-string v0, "IN"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1145
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v10, 0x0

    aput-object v4, v0, v10

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDispositionOriginalTo([Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 1099
    .end local v12    # "notificationStatus":I
    .end local v13    # "direction":J
    :catchall_2
    move-exception v0

    move v10, v2

    move-object v2, v0

    .end local v2    # "hasError":Z
    .end local v3    # "imdnId":Ljava/lang/String;
    .end local v4    # "opUri":Ljava/lang/String;
    .end local v5    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v6    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v7    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .end local v9    # "rcsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1151
    .restart local v3    # "imdnId":Ljava/lang/String;
    .restart local v4    # "opUri":Ljava/lang/String;
    .restart local v5    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .restart local v6    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .restart local v7    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    .restart local v9    # "rcsCursor":Landroid/database/Cursor;
    .local v10, "hasError":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_3
    move-exception v0

    move-object v11, v0

    invoke-static {v2, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v11

    .end local v10    # "hasError":Z
    .restart local v2    # "hasError":Z
    :cond_5
    :goto_2
    if-eqz v9, :cond_6

    const/4 v0, 0x0

    invoke-static {v0, v9}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_3

    :cond_6
    const/4 v0, 0x0

    .line 1153
    .end local v9    # "rcsCursor":Landroid/database/Cursor;
    :goto_3
    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v6

    .line 1154
    iput-object v6, v5, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 1156
    if-eqz v2, :cond_7

    .line 1157
    return-object v0

    .line 1159
    :cond_7
    new-instance v9, Landroid/util/Pair;

    invoke-direct {v9, v5, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v9
.end method

.method public getInitialSyncStatusByLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;
    .locals 9
    .param p1, "line"    # Ljava/lang/String;
    .param p2, "type"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    .line 154
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getInitialSyncStatusByLine: line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getInitialSyncStatusByLine: type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "multilinestatus"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 159
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 160
    .local v1, "cs":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 161
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 163
    :cond_0
    const-string v3, "initsync_status"

    .line 164
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 163
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    .line 165
    .local v3, "initStatus":I
    const-string v4, "messagetype"

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 166
    .local v4, "msgType":I
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->valueOf(I)Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v5

    .line 167
    .local v5, "savedType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "getInitialSyncStatusByLine: initStatus "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    invoke-virtual {p2, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 170
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v6

    invoke-virtual {v6, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveInitialSyncStatus(I)V

    .line 173
    invoke-static {v3}, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->valueOf(I)Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 173
    return-object v6

    .line 175
    .end local v3    # "initStatus":I
    .end local v4    # "msgType":I
    .end local v5    # "savedType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :cond_1
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_0

    goto :goto_0

    .line 159
    :catchall_0
    move-exception v2

    .end local v0    # "queryMessageUri":Landroid/net/Uri;
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "line":Ljava/lang/String;
    .end local p2    # "type":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 178
    .restart local v0    # "queryMessageUri":Landroid/net/Uri;
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "line":Ljava/lang/String;
    .restart local p2    # "type":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 179
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;->DEFAULT:Lcom/sec/internal/ims/cmstore/omanetapi/OMASyncEventType;

    return-object v1
.end method

.method public getMmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 3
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

    .line 1041
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getMmsObjectFromPduAndAddress(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;

    move-result-object v0

    .line 1042
    .local v0, "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 1043
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryPartsBufferDBUsingPduBufferId(J)Landroid/database/Cursor;

    move-result-object v1

    .line 1042
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getMmsPartHttpPayloadFromCursor(Landroid/database/Cursor;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v1

    .line 1044
    .local v1, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1047
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    return-object v2
.end method

.method public getObjectIdFlagNamePairFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 11
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 188
    const/4 v0, 0x0

    .line 189
    .local v0, "cursor":Landroid/database/Cursor;
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v2, 0x11

    const/4 v3, 0x1

    const/4 v4, 0x3

    if-ne v1, v4, :cond_0

    .line 190
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb SMS"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querySMSBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto/16 :goto_0

    .line 192
    :cond_0
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v4, 0x4

    if-ne v1, v4, :cond_1

    .line 193
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb PDU"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querymmsPduBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 195
    :cond_1
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v1, v3, :cond_2

    .line 196
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb RCS"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 198
    :cond_2
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v1, v2, :cond_3

    .line 199
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb VVM"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 201
    :cond_3
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v4, 0x15

    if-ne v1, v4, :cond_4

    .line 202
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb FAX"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 204
    :cond_4
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v4, 0x10

    if-ne v1, v4, :cond_5

    .line 205
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getObjectIdFlagNamePairFromBufDb CALL LOG"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryCallLogDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 207
    :cond_5
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v4, 0x12

    if-ne v1, v4, :cond_6

    .line 208
    iget-wide v4, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmGreetingBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 210
    :cond_6
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v4, "illegal message type from buffer DB"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :goto_0
    const-string v1, ""

    .line 214
    .local v1, "objId":Ljava/lang/String;
    const-string v4, ""

    .line 215
    .local v4, "flagName":Ljava/lang/String;
    move-object v5, v0

    .local v5, "cs":Landroid/database/Cursor;
    const/4 v6, 0x0

    .line 216
    if-eqz v5, :cond_c

    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_c

    .line 217
    const-string/jumbo v7, "res_url"

    .line 218
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 217
    invoke-interface {v5, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 219
    .local v7, "resUrl":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "resUrl : "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    const-string/jumbo v8, "syncaction"

    .line 221
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 220
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 222
    .local v8, "action":I
    sget-object v9, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v9

    if-ne v8, v9, :cond_9

    .line 223
    iget v9, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "\\Seen"

    if-ne v9, v2, :cond_8

    .line 224
    :try_start_1
    const-string v2, "flagRead"

    .line 225
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 224
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 226
    .local v2, "read":I
    if-nez v2, :cond_7

    .line 227
    const-string v9, "\\Flagged"

    move-object v4, v9

    goto :goto_1

    .line 229
    :cond_7
    move-object v4, v10

    .line 231
    .end local v2    # "read":I
    :goto_1
    goto :goto_2

    .line 232
    :cond_8
    move-object v2, v10

    .end local v4    # "flagName":Ljava/lang/String;
    .local v2, "flagName":Ljava/lang/String;
    move-object v4, v2

    .line 234
    .end local v2    # "flagName":Ljava/lang/String;
    .restart local v4    # "flagName":Ljava/lang/String;
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "FlagNames: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 235
    :cond_9
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    if-ne v8, v2, :cond_a

    .line 236
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v9, "FlagNames Delete"

    invoke-static {v2, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    const-string v2, "\\Deleted"

    move-object v4, v2

    .end local v4    # "flagName":Ljava/lang/String;
    .restart local v2    # "flagName":Ljava/lang/String;
    goto :goto_3

    .line 239
    .end local v2    # "flagName":Ljava/lang/String;
    .restart local v4    # "flagName":Ljava/lang/String;
    :cond_a
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "illegal action status type :"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    :goto_3
    if-nez v7, :cond_b

    .line 243
    const-string v2, ""

    move-object v7, v2

    .line 246
    :cond_b
    const/16 v2, 0x2f

    invoke-virtual {v7, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v7, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v1, v2

    goto :goto_4

    .line 215
    .end local v7    # "resUrl":Ljava/lang/String;
    .end local v8    # "action":I
    :catchall_0
    move-exception v2

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v1    # "objId":Ljava/lang/String;
    .end local v4    # "flagName":Ljava/lang/String;
    .end local v5    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 248
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "objId":Ljava/lang/String;
    .restart local v4    # "flagName":Ljava/lang/String;
    .restart local v5    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v3

    invoke-static {v2, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_c
    :goto_4
    if-eqz v5, :cond_d

    invoke-static {v6, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 250
    .end local v5    # "cs":Landroid/database/Cursor;
    :cond_d
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v1, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public getObjectIdPartIdFromMmsBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 13
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 656
    const-string v0, ""

    .line 657
    .local v0, "ObjectId":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 659
    .local v1, "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 661
    .local v2, "rowId":J
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querymmsPduBufferDB(J)Landroid/database/Cursor;

    move-result-object v4

    .line 662
    .local v4, "pduCursor":Landroid/database/Cursor;
    const/16 v5, 0x2f

    const-string v6, ""

    if-eqz v4, :cond_1

    .line 663
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 664
    const-string/jumbo v7, "res_url"

    .line 665
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 664
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 666
    .local v7, "resUrl":Ljava/lang/String;
    sget-object v8, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "resUrl: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v7}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    if-nez v7, :cond_0

    .line 668
    move-object v0, v6

    goto :goto_0

    .line 670
    :cond_0
    invoke-virtual {v7, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v8

    .line 672
    .end local v7    # "resUrl":Ljava/lang/String;
    :goto_0
    goto :goto_1

    .line 661
    :catchall_0
    move-exception v5

    goto/16 :goto_5

    .line 674
    :cond_1
    move-object v0, v6

    .line 676
    :cond_2
    :goto_1
    const/4 v7, 0x0

    if-eqz v4, :cond_3

    invoke-static {v7, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 678
    .end local v4    # "pduCursor":Landroid/database/Cursor;
    :cond_3
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryPartsBufferDBUsingPduBufferId(J)Landroid/database/Cursor;

    move-result-object v4

    .line 679
    .local v4, "partCursor":Landroid/database/Cursor;
    if-eqz v4, :cond_7

    .line 680
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_7

    .line 684
    :cond_4
    const-string/jumbo v8, "payloadurl"

    .line 685
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 684
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 686
    .local v8, "url":Ljava/lang/String;
    sget-object v9, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "payLoadurl: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 687
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 688
    move-object v9, v6

    .local v9, "id":Ljava/lang/String;
    goto :goto_2

    .line 690
    .end local v9    # "id":Ljava/lang/String;
    :cond_5
    invoke-virtual {v8, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 691
    .restart local v9    # "id":Ljava/lang/String;
    sget-object v10, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "partId: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 693
    :goto_2
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 694
    goto :goto_3

    .line 696
    :cond_6
    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 697
    .end local v8    # "url":Ljava/lang/String;
    .end local v9    # "id":Ljava/lang/String;
    :goto_3
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v8, :cond_4

    goto :goto_4

    .line 678
    :catchall_1
    move-exception v5

    .end local v0    # "ObjectId":Ljava/lang/String;
    .end local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "rowId":J
    .end local v4    # "partCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 700
    .restart local v0    # "ObjectId":Ljava/lang/String;
    .restart local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "rowId":J
    .restart local v4    # "partCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_2
    move-exception v6

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_7
    :goto_4
    if-eqz v4, :cond_8

    invoke-static {v7, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 701
    .end local v4    # "partCursor":Landroid/database/Cursor;
    :cond_8
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v4

    .line 661
    .end local v0    # "ObjectId":Ljava/lang/String;
    .end local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :goto_5
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 676
    .restart local v0    # "ObjectId":Ljava/lang/String;
    .restart local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "rowId":J
    .local v4, "pduCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_3
    move-exception v6

    if-eqz v4, :cond_9

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_9
    throw v6
.end method

.method public getObjectIdPartIdFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 10
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 569
    const-string v0, ""

    .line 570
    .local v0, "ObjectId":Ljava/lang/String;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 572
    .local v1, "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-wide v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 574
    .local v2, "rowId":J
    invoke-direct {p0, v2, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;

    move-result-object v4

    .line 575
    .local v4, "rcsCursor":Landroid/database/Cursor;
    const-string v5, ""

    if-eqz v4, :cond_2

    .line 576
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 577
    const-string/jumbo v6, "res_url"

    .line 578
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 577
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 579
    .local v6, "resUrl":Ljava/lang/String;
    sget-object v7, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "resUrl: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    const/16 v7, 0x2f

    if-nez v6, :cond_0

    .line 581
    move-object v0, v5

    goto :goto_0

    .line 583
    :cond_0
    invoke-virtual {v6, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    move-object v0, v5

    .line 586
    :goto_0
    const-string/jumbo v5, "payloadpartFull"

    .line 587
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 586
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 588
    .local v5, "payloadUrl":Ljava/lang/String;
    if-eqz v5, :cond_1

    .line 589
    invoke-virtual {v5, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 590
    .local v7, "id":Ljava/lang/String;
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 592
    .end local v5    # "payloadUrl":Ljava/lang/String;
    .end local v6    # "resUrl":Ljava/lang/String;
    .end local v7    # "id":Ljava/lang/String;
    :cond_1
    goto :goto_1

    .line 574
    :catchall_0
    move-exception v5

    goto :goto_2

    .line 594
    :cond_2
    move-object v0, v5

    .line 596
    :cond_3
    :goto_1
    if-eqz v4, :cond_4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 597
    .end local v4    # "rcsCursor":Landroid/database/Cursor;
    :cond_4
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v4

    .line 574
    .end local v0    # "ObjectId":Ljava/lang/String;
    .end local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "rowId":J
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :goto_2
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 596
    .restart local v0    # "ObjectId":Ljava/lang/String;
    .restart local v1    # "partId":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "rowId":J
    .restart local v4    # "rcsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v6

    if-eqz v4, :cond_5

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_5
    throw v6
.end method

.method public getPayloadPartUrlFromMmsBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/util/List;
    .locals 8
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 707
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 709
    .local v0, "partUrl":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-wide v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 711
    .local v1, "rowId":J
    invoke-direct {p0, v1, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryPartsBufferDBUsingPduBufferId(J)Landroid/database/Cursor;

    move-result-object v3

    .line 712
    .local v3, "partCursor":Landroid/database/Cursor;
    if-eqz v3, :cond_2

    .line 713
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 715
    :cond_0
    const-string/jumbo v4, "payloadurl"

    .line 716
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 715
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 717
    .local v4, "url":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "payLoadurl: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 718
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 719
    goto :goto_0

    .line 721
    :cond_1
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 722
    .end local v4    # "url":Ljava/lang/String;
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_0

    goto :goto_1

    .line 711
    :catchall_0
    move-exception v4

    .end local v0    # "partUrl":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v1    # "rowId":J
    .end local v3    # "partCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 725
    .restart local v0    # "partUrl":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v1    # "rowId":J
    .restart local v3    # "partCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_2
    :goto_1
    if-eqz v3, :cond_3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 726
    .end local v3    # "partCursor":Landroid/database/Cursor;
    :cond_3
    return-object v0
.end method

.method public getPayloadPartUrlFromMmsPartUsingPartBufferId(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 7
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 731
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 732
    .local v0, "rowId":J
    const/4 v2, 0x0

    .line 733
    .local v2, "partUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryPartsBufferDBUsingPartBufferId(J)Landroid/database/Cursor;

    move-result-object v3

    .line 734
    .local v3, "partCursor":Landroid/database/Cursor;
    if-eqz v3, :cond_0

    .line 735
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 736
    const-string/jumbo v4, "payloadurl"

    .line 737
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 736
    invoke-interface {v3, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object v2, v4

    .line 738
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "payLoadurl: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 733
    :catchall_0
    move-exception v4

    .end local v0    # "rowId":J
    .end local v2    # "partUrl":Ljava/lang/String;
    .end local v3    # "partCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 741
    .restart local v0    # "rowId":J
    .restart local v2    # "partUrl":Ljava/lang/String;
    .restart local v3    # "partCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    const/4 v4, 0x0

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 742
    .end local v3    # "partCursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method

.method public getPayloadPartandAllPayloadUrlFromRCSBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 7
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 602
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getPayloadPartandAllPayloadUrlFromRCSBufDb()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 605
    .local v0, "rowId":J
    const-string v2, ""

    .line 606
    .local v2, "payloadpartUrl":Ljava/lang/String;
    const-string v3, ""

    .line 607
    .local v3, "payloadUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;

    move-result-object v4

    .line 608
    .local v4, "rcsCursor":Landroid/database/Cursor;
    if-eqz v4, :cond_0

    .line 609
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 610
    const-string/jumbo v5, "payloadpartFull"

    .line 611
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 610
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 612
    const-string/jumbo v5, "payloadurl"

    .line 613
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 612
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v5

    goto :goto_0

    .line 607
    :catchall_0
    move-exception v5

    .end local v0    # "rowId":J
    .end local v2    # "payloadpartUrl":Ljava/lang/String;
    .end local v3    # "payloadUrl":Ljava/lang/String;
    .end local v4    # "rcsCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 616
    .restart local v0    # "rowId":J
    .restart local v2    # "payloadpartUrl":Ljava/lang/String;
    .restart local v3    # "payloadUrl":Ljava/lang/String;
    .restart local v4    # "rcsCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v6

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_0
    :goto_0
    if-eqz v4, :cond_1

    const/4 v5, 0x0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 617
    .end local v4    # "rcsCursor":Landroid/database/Cursor;
    :cond_1
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v4
.end method

.method public getRCSObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 7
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

    .line 907
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 908
    const/4 v0, 0x0

    .line 910
    .local v0, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 911
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryrcsMessageBufferDB(J)Landroid/database/Cursor;

    move-result-object v1

    .local v1, "cursor":Landroid/database/Cursor;
    const/4 v3, 0x0

    .line 912
    if-eqz v1, :cond_2

    .line 913
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 914
    const-string v4, "message_isslm"

    .line 915
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 914
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 916
    .local v4, "isSlm":I
    const-string v5, "is_filetransfer"

    .line 917
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 916
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 919
    .local v5, "isFt":I
    if-ne v4, v2, :cond_0

    .line 921
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getRCSObjectPairFromCursor :: standalone msg"

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 922
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getSlmObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;

    move-result-object v2

    move-object v0, v2

    goto :goto_0

    .line 923
    :cond_0
    if-ne v5, v2, :cond_1

    .line 925
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getRCSObjectPairFromCursor :: file transfer"

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 926
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getFtObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;

    move-result-object v2

    move-object v0, v2

    goto :goto_0

    .line 929
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v6, "getRCSObjectPairFromCursor :: chat"

    invoke-static {v2, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 930
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getChatObjectPairFromCursor(Landroid/database/Cursor;)Landroid/util/Pair;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_0

    .line 911
    .end local v4    # "isSlm":I
    .end local v5    # "isFt":I
    :catchall_0
    move-exception v2

    .end local v0    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 934
    .restart local v0    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v1    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_0
    if-eqz v1, :cond_4

    invoke-static {v3, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    goto :goto_1

    .line 936
    .end local v1    # "cursor":Landroid/database/Cursor;
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getRCSObjectPairFromCursor :: unsupported type"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 938
    :cond_4
    :goto_1
    return-object v0
.end method

.method public getResourceUrlFlagNamePairFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 9
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 254
    const/4 v0, 0x0

    .line 255
    .local v0, "cursor":Landroid/database/Cursor;
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v2, 0x11

    const/4 v3, 0x3

    if-ne v1, v3, :cond_0

    .line 256
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb SMS"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querySMSBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 258
    :cond_0
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_1

    .line 259
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb PDU"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querymmsPduBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 261
    :cond_1
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    .line 262
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb RCS"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryRCSMessageDBUsingRowId(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 264
    :cond_2
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    if-ne v1, v2, :cond_3

    .line 265
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb VVM"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 266
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 267
    :cond_3
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0x15

    if-ne v1, v3, :cond_4

    .line 268
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb FAX"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryFaxBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 270
    :cond_4
    iget v1, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    const/16 v3, 0x10

    if-ne v1, v3, :cond_5

    .line 271
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getResourceUrlFlagNamePairFromBufDb CALL LOG"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryCallLogDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    goto :goto_0

    .line 274
    :cond_5
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v3, "illegal message type from buffer DB"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    :goto_0
    const-string v1, ""

    .line 278
    .local v1, "resUrl":Ljava/lang/String;
    const-string v3, ""

    .line 279
    .local v3, "flagName":Ljava/lang/String;
    move-object v4, v0

    .local v4, "cs":Landroid/database/Cursor;
    const/4 v5, 0x0

    .line 280
    if-eqz v4, :cond_a

    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 281
    const-string/jumbo v6, "res_url"

    .line 282
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 281
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v1, v6

    .line 283
    sget-object v6, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "resUrl : "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    const-string/jumbo v6, "syncaction"

    .line 285
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 284
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    .line 286
    .local v6, "action":I
    sget-object v7, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Update:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v7}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v7

    if-ne v6, v7, :cond_8

    .line 287
    iget v7, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "\\Seen"

    if-ne v7, v2, :cond_7

    .line 288
    :try_start_1
    const-string v2, "flagRead"

    .line 289
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 288
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 290
    .local v2, "read":I
    if-nez v2, :cond_6

    .line 291
    const-string v7, "\\Flagged"

    move-object v3, v7

    goto :goto_1

    .line 293
    :cond_6
    move-object v3, v8

    .line 295
    .end local v2    # "read":I
    :goto_1
    goto :goto_2

    .line 296
    :cond_7
    move-object v2, v8

    .end local v3    # "flagName":Ljava/lang/String;
    .local v2, "flagName":Ljava/lang/String;
    move-object v3, v2

    .line 298
    .end local v2    # "flagName":Ljava/lang/String;
    .restart local v3    # "flagName":Ljava/lang/String;
    :goto_2
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FlagNames: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    .line 299
    :cond_8
    sget-object v2, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->Delete:Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;

    invoke-virtual {v2}, Lcom/sec/internal/ims/cmstore/CloudMessageBufferDBEventSchedulingRule$ActionStatusFlag;->getId()I

    move-result v2

    if-ne v6, v2, :cond_9

    .line 300
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v7, "FlagNames Delete"

    invoke-static {v2, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    const-string v2, "\\Deleted"

    move-object v3, v2

    goto :goto_3

    .line 303
    :cond_9
    sget-object v2, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "illegal action status type :"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 279
    .end local v6    # "action":I
    :catchall_0
    move-exception v2

    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v1    # "resUrl":Ljava/lang/String;
    .end local v3    # "flagName":Ljava/lang/String;
    .end local v4    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 307
    .restart local v0    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "resUrl":Ljava/lang/String;
    .restart local v3    # "flagName":Ljava/lang/String;
    .restart local v4    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v2, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_a
    :goto_3
    if-eqz v4, :cond_b

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 309
    .end local v4    # "cs":Landroid/database/Cursor;
    :cond_b
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public getSearchCursorByLine(Ljava/lang/String;Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;)Ljava/lang/String;
    .locals 7
    .param p1, "line"    # Ljava/lang/String;
    .param p2, "type"    # Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    .line 125
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSearchCursorByLine: line "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSearchCursorByLine: type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->CONTENT_URI_BUFFERDB:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "multilinestatus"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 130
    .local v0, "queryMessageUri":Landroid/net/Uri;
    iget-object v1, p0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->mResolver:Landroid/content/ContentResolver;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 131
    .local v1, "cs":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 132
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 134
    :cond_0
    const-string v3, "initsync_cusor"

    .line 135
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 134
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 136
    .local v3, "searchCursor":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getSearchCursorByLine: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    const-string v4, "messagetype"

    .line 138
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 137
    invoke-static {v4}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->valueOf(I)Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;

    move-result-object v4

    .line 139
    .local v4, "savedType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    invoke-virtual {p2, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 141
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v5

    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->saveObjectSearchCursor(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    nop

    .line 149
    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 144
    return-object v3

    .line 146
    .end local v3    # "searchCursor":Ljava/lang/String;
    .end local v4    # "savedType":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :cond_1
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v3, :cond_0

    goto :goto_0

    .line 130
    :catchall_0
    move-exception v2

    .end local v0    # "queryMessageUri":Landroid/net/Uri;
    .end local v1    # "cs":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "line":Ljava/lang/String;
    .end local p2    # "type":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :try_start_2
    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 149
    .restart local v0    # "queryMessageUri":Landroid/net/Uri;
    .restart local v1    # "cs":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "line":Ljava/lang/String;
    .restart local p2    # "type":Lcom/sec/internal/ims/cmstore/omanetapi/synchandler/SyncMsgType;
    :catchall_1
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    invoke-static {v2, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 150
    .end local v1    # "cs":Landroid/database/Cursor;
    :cond_3
    const-string v1, ""

    return-object v1
.end method

.method public getSmsObjectIdFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 341
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 343
    .local v0, "rowId":J
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querySMSBufferDB(J)Landroid/database/Cursor;

    move-result-object v2

    .line 344
    .local v2, "cursor":Landroid/database/Cursor;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 345
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 346
    const-string/jumbo v5, "res_url"

    .line 347
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 346
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 349
    .local v5, "id":Ljava/lang/String;
    if-nez v5, :cond_0

    .line 350
    nop

    .line 356
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 350
    return-object v3

    .line 353
    :cond_0
    const/16 v3, 0x2f

    :try_start_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 356
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 353
    return-object v3

    .line 343
    .end local v5    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 356
    .restart local v0    # "rowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 357
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public getSmsObjectPairFromCursor(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 16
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

    .line 948
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 950
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    move-object/from16 v3, p1

    iget-wide v4, v3, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {v1, v4, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querySMSBufferDB(J)Landroid/database/Cursor;

    move-result-object v4

    .line 951
    .local v4, "cursor":Landroid/database/Cursor;
    if-eqz v4, :cond_4

    .line 952
    :try_start_0
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 953
    new-instance v0, Lcom/sec/internal/omanetapi/nms/data/Object;

    invoke-direct {v0}, Lcom/sec/internal/omanetapi/nms/data/Object;-><init>()V

    .line 955
    .local v0, "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    new-instance v5, Lcom/sec/internal/omanetapi/nms/data/FlagList;

    invoke-direct {v5}, Lcom/sec/internal/omanetapi/nms/data/FlagList;-><init>()V

    iput-object v5, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    .line 957
    const-string/jumbo v5, "read"

    .line 958
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 957
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    .line 959
    .local v5, "read":I
    const-string/jumbo v6, "type"

    .line 960
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 959
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 961
    .local v6, "direction":J
    const-string v8, "\\Flagged"

    const-wide/16 v9, 0x2

    const/4 v11, 0x1

    if-eq v5, v11, :cond_1

    cmp-long v12, v6, v9

    if-nez v12, :cond_0

    goto :goto_0

    .line 967
    :cond_0
    :try_start_1
    iget-object v12, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    iput-object v8, v12, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    goto :goto_1

    .line 963
    :cond_1
    :goto_0
    iget-object v12, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->flags:Lcom/sec/internal/omanetapi/nms/data/FlagList;

    const-string v13, "\\Seen"

    filled-new-array {v8, v13}, [Ljava/lang/String;

    move-result-object v8

    iput-object v8, v12, Lcom/sec/internal/omanetapi/nms/data/FlagList;->flag:[Ljava/lang/String;

    .line 972
    :goto_1
    const/4 v8, 0x0

    .line 973
    .local v8, "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    new-instance v12, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 975
    .local v12, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    iget-object v13, v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->sFormatOfName:Ljava/text/SimpleDateFormat;

    new-instance v14, Ljava/util/Date;

    const-string v15, "date"

    .line 976
    invoke-interface {v4, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 975
    invoke-interface {v4, v15}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    invoke-direct {v14, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v13, v14}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    .line 977
    .local v9, "date":Ljava/lang/String;
    new-array v10, v11, [Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v9, v10, v13

    invoke-virtual {v12, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDate([Ljava/lang/String;)V

    .line 981
    const-string v10, "address"

    .line 982
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 981
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 984
    .local v10, "address":Ljava/lang/String;
    const-wide/16 v14, 0x1

    cmp-long v14, v6, v14

    if-nez v14, :cond_2

    .line 985
    const-string v14, "IN"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 988
    new-array v14, v11, [Ljava/lang/String;

    .line 989
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v13

    .line 988
    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 992
    new-array v14, v11, [Ljava/lang/String;

    .line 994
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v15

    .line 993
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v13

    .line 992
    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    goto :goto_2

    .line 996
    :cond_2
    const-wide/16 v14, 0x2

    cmp-long v14, v6, v14

    if-nez v14, :cond_3

    .line 997
    const-string v14, "OUT"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setDirection([Ljava/lang/String;)V

    .line 1000
    new-array v14, v11, [Ljava/lang/String;

    .line 1001
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v13

    .line 1000
    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setTo([Ljava/lang/String;)V

    .line 1004
    new-array v14, v11, [Ljava/lang/String;

    .line 1006
    invoke-static {}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getInstance()Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/internal/ims/cmstore/utils/CloudMessagePreferenceManager;->getUserCtn()Ljava/lang/String;

    move-result-object v15

    .line 1005
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getE164FormatNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v13

    .line 1004
    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setFrom([Ljava/lang/String;)V

    .line 1010
    :cond_3
    :goto_2
    const-string v14, "no"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setCpmGroup([Ljava/lang/String;)V

    .line 1014
    new-array v11, v11, [Ljava/lang/String;

    sget-object v14, Lcom/sec/internal/ims/cmstore/strategy/ATTCmStrategy$ATTMessageContextValues;->pagerMessage:Ljava/lang/String;

    aput-object v14, v11, v13

    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setMessageContext([Ljava/lang/String;)V

    .line 1018
    invoke-virtual {v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v11

    move-object v8, v11

    .line 1019
    iput-object v8, v0, Lcom/sec/internal/omanetapi/nms/data/Object;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    .line 1021
    new-instance v11, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    const-string v13, "form-data;name=\"attachments\";filename=\"sms.txt\""

    const-string/jumbo v14, "text/plain"

    const-string v15, "body"

    .line 1024
    invoke-interface {v4, v15}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v15

    .line 1023
    invoke-interface {v4, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v11, v13, v14, v15}, Lcom/sec/internal/ims/util/httpclient/HttpPostBody;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1026
    .local v11, "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v13, Landroid/util/Pair;

    invoke-direct {v13, v0, v11}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, v13

    goto :goto_3

    .line 950
    .end local v0    # "object":Lcom/sec/internal/omanetapi/nms/data/Object;
    .end local v5    # "read":I
    .end local v6    # "direction":J
    .end local v8    # "attributes":Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    .end local v9    # "date":Ljava/lang/String;
    .end local v10    # "address":Ljava/lang/String;
    .end local v11    # "part":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    .end local v12    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :catchall_0
    move-exception v0

    move-object v5, v0

    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .end local v4    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1030
    .restart local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Lcom/sec/internal/omanetapi/nms/data/Object;Lcom/sec/internal/ims/util/httpclient/HttpPostBody;>;"
    .restart local v4    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v0

    move-object v6, v0

    invoke-static {v5, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_4
    :goto_3
    if-eqz v4, :cond_5

    const/4 v0, 0x0

    invoke-static {v0, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1032
    .end local v4    # "cursor":Landroid/database/Cursor;
    :cond_5
    return-object v2
.end method

.method public getSummaryObjectIdFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 317
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 319
    .local v0, "rowId":J
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->querySummaryDB(J)Landroid/database/Cursor;

    move-result-object v2

    .line 320
    .local v2, "cursor":Landroid/database/Cursor;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 321
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 322
    const-string/jumbo v5, "res_url"

    .line 323
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 322
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    .local v5, "id":Ljava/lang/String;
    if-nez v5, :cond_0

    .line 326
    nop

    .line 332
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 326
    return-object v3

    .line 329
    :cond_0
    const/16 v3, 0x2f

    :try_start_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 332
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 329
    return-object v3

    .line 319
    .end local v5    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 332
    .restart local v0    # "rowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 333
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public getVVMGreetingObjectPairFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Landroid/util/Pair;
    .locals 3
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

    .line 499
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVVMGreetingObjectPairFromBufDb"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getVvmObjectFromDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/omanetapi/nms/data/Object;

    move-result-object v0

    .line 501
    .local v0, "obj":Lcom/sec/internal/omanetapi/nms/data/Object;
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->getVvmGreetingBodyFromDB(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/util/httpclient/HttpPostBody;

    move-result-object v1

    .line 502
    .local v1, "body":Lcom/sec/internal/ims/util/httpclient/HttpPostBody;
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method public getVVMGreetingTypeFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 747
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVVMGreetingTypeFromBufDb"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 749
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmGreetingBufferDB(J)Landroid/database/Cursor;

    move-result-object v0

    .line 750
    .local v0, "vvmCursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 751
    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 753
    const-string v2, "greetingtype"

    .line 754
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 753
    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    .line 755
    .local v2, "type":I
    sget-object v3, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getVVMGreetingTypeFromBufDb : type "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    invoke-static {v2}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->valueOf(I)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 759
    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 756
    return-object v3

    .line 749
    .end local v2    # "type":I
    :catchall_0
    move-exception v1

    .end local v0    # "vvmCursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 759
    .restart local v0    # "vvmCursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v2

    :cond_0
    if-eqz v0, :cond_1

    invoke-static {v1, v0}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 760
    .end local v0    # "vvmCursor":Landroid/database/Cursor;
    :cond_1
    sget-object v0, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;->Default:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmGreetingType;

    return-object v0
.end method

.method public getVVMGreetingpayLoadUrlFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 404
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 405
    .local v0, "rowId":J
    const/4 v2, 0x0

    .line 407
    .local v2, "payloadUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmGreetingBufferDB(J)Landroid/database/Cursor;

    move-result-object v3

    .line 408
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 409
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 410
    const-string/jumbo v5, "payloadurl"

    .line 411
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 410
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 413
    if-nez v2, :cond_0

    .line 414
    const-string v5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 418
    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 414
    return-object v5

    .line 407
    :catchall_0
    move-exception v4

    .end local v0    # "rowId":J
    .end local v2    # "payloadUrl":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 418
    .restart local v0    # "rowId":J
    .restart local v2    # "payloadUrl":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_0
    if-eqz v3, :cond_1

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 419
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method

.method public getVVMObjectIdFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 363
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 365
    .local v0, "rowId":J
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v2

    .line 366
    .local v2, "cursor":Landroid/database/Cursor;
    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    .line 367
    :try_start_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 368
    const-string/jumbo v5, "res_url"

    .line 369
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 368
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 371
    .local v5, "id":Ljava/lang/String;
    if-nez v5, :cond_0

    .line 372
    nop

    .line 378
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 372
    return-object v3

    .line 375
    :cond_0
    const/16 v3, 0x2f

    :try_start_1
    invoke-virtual {v5, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 378
    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 375
    return-object v3

    .line 365
    .end local v5    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v3

    .end local v0    # "rowId":J
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_2
    throw v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 378
    .restart local v0    # "rowId":J
    .restart local v2    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v4

    invoke-static {v3, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v4

    :cond_1
    if-eqz v2, :cond_2

    invoke-static {v4, v2}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 379
    .end local v2    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public getVVMServiceProfileFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;)Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .locals 13
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .param p2, "profile"    # Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;

    .line 424
    sget-object v0, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getVVMServiceProfileFromBufDb"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    const/4 v0, 0x0

    if-eqz p1, :cond_b

    if-nez p2, :cond_0

    goto/16 :goto_4

    .line 430
    :cond_0
    const/4 v1, 0x0

    .line 431
    .local v1, "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    iget v2, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mDBIndex:I

    .line 432
    .local v2, "type":I
    iget-wide v3, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 433
    .local v3, "rowId":J
    const/16 v5, 0x13

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v2, v5, :cond_8

    const/16 v5, 0x14

    if-eq v2, v5, :cond_1

    goto/16 :goto_3

    .line 457
    :cond_1
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmProfileBufferDB(J)Landroid/database/Cursor;

    move-result-object v5

    .line 458
    .local v5, "profilecursor":Landroid/database/Cursor;
    if-eqz v5, :cond_6

    .line 459
    :try_start_0
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_6

    .line 460
    const-string/jumbo v8, "profile_changetype"

    .line 461
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 460
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 462
    .local v8, "changeType":I
    new-instance v9, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 463
    .local v9, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    sget-object v10, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->VOICEMAILTOTEXT:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->getId()I

    move-result v10

    if-ne v10, v8, :cond_2

    .line 464
    const-string v10, "email_addr1"

    .line 465
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 464
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 466
    .local v10, "email1":Ljava/lang/String;
    const-string v11, "email_addr2"

    .line 467
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 466
    invoke-interface {v5, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 468
    .local v11, "email2":Ljava/lang/String;
    const/4 v12, 0x2

    new-array v12, v12, [Ljava/lang/String;

    aput-object v10, v12, v6

    aput-object v11, v12, v7

    invoke-virtual {v9, v12}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setEmailAddress([Ljava/lang/String;)V

    .line 471
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->VOICEMAILTOTEXT:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    move-object v1, v6

    .line 472
    .end local v10    # "email1":Ljava/lang/String;
    .end local v11    # "email2":Ljava/lang/String;
    goto :goto_0

    :cond_2
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->ACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->getId()I

    move-result v6

    if-ne v6, v8, :cond_3

    .line 473
    const-string/jumbo v6, "true"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setVVMOn([Ljava/lang/String;)V

    .line 476
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->ACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    move-object v1, v6

    goto :goto_0

    .line 477
    :cond_3
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->DEACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->getId()I

    move-result v6

    if-ne v6, v8, :cond_4

    .line 478
    const-string v6, "false"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setVVMOn([Ljava/lang/String;)V

    .line 481
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->DEACTIVATE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    move-object v1, v6

    goto :goto_0

    .line 482
    :cond_4
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->FULLPROFILE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    invoke-virtual {v6}, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->getId()I

    move-result v6

    if-ne v6, v8, :cond_5

    .line 483
    sget-object v6, Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;->FULLPROFILE:Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;

    move-object v1, v6

    .line 485
    :cond_5
    :goto_0
    invoke-virtual {v9}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v6

    iput-object v6, p2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 457
    .end local v8    # "changeType":I
    .end local v9    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :catchall_0
    move-exception v0

    .end local v1    # "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .end local v2    # "type":I
    .end local v3    # "rowId":J
    .end local v5    # "profilecursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .end local p2    # "profile":Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 488
    .restart local v1    # "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .restart local v2    # "type":I
    .restart local v3    # "rowId":J
    .restart local v5    # "profilecursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .restart local p2    # "profile":Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;
    :catchall_1
    move-exception v6

    invoke-static {v0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_6
    :goto_1
    if-eqz v5, :cond_7

    invoke-static {v0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 489
    .end local v5    # "profilecursor":Landroid/database/Cursor;
    :cond_7
    goto :goto_3

    .line 435
    :cond_8
    invoke-direct {p0, v3, v4}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmPinBufferDB(J)Landroid/database/Cursor;

    move-result-object v5

    .line 436
    .local v5, "pincursor":Landroid/database/Cursor;
    if-eqz v5, :cond_9

    .line 437
    :try_start_2
    invoke-interface {v5}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v8

    if-eqz v8, :cond_9

    .line 438
    const-string v8, "oldpwd"

    .line 439
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 438
    invoke-interface {v5, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 441
    .local v8, "oldPwd":Ljava/lang/String;
    const-string v9, "newpwd"

    .line 442
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 441
    invoke-interface {v5, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 444
    .local v9, "newPwd":Ljava/lang/String;
    new-instance v10, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;

    invoke-direct {v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;-><init>()V

    .line 445
    .local v10, "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    new-array v11, v7, [Ljava/lang/String;

    aput-object v8, v11, v6

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setOldPwd([Ljava/lang/String;)V

    .line 448
    new-array v7, v7, [Ljava/lang/String;

    aput-object v9, v7, v6

    invoke-virtual {v10, v7}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->setPwd([Ljava/lang/String;)V

    .line 451
    invoke-virtual {v10}, Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;->getAttributeList()Lcom/sec/internal/omanetapi/nms/data/AttributeList;

    move-result-object v6

    iput-object v6, p2, Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;->attributes:Lcom/sec/internal/omanetapi/nms/data/AttributeList;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    .line 435
    .end local v8    # "oldPwd":Ljava/lang/String;
    .end local v9    # "newPwd":Ljava/lang/String;
    .end local v10    # "trans":Lcom/sec/internal/ims/cmstore/omanetapi/nms/data/AttributeTranslator;
    :catchall_2
    move-exception v0

    .end local v1    # "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .end local v2    # "type":I
    .end local v3    # "rowId":J
    .end local v5    # "pincursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .end local p2    # "profile":Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 454
    .restart local v1    # "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .restart local v2    # "type":I
    .restart local v3    # "rowId":J
    .restart local v5    # "pincursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    .restart local p2    # "profile":Lcom/sec/internal/ims/cmstore/omanetapi/tmoappapi/data/VvmServiceProfile;
    :catchall_3
    move-exception v6

    invoke-static {v0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v6

    :cond_9
    :goto_2
    if-eqz v5, :cond_a

    invoke-static {v0, v5}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 455
    .end local v5    # "pincursor":Landroid/database/Cursor;
    :cond_a
    nop

    .line 493
    :goto_3
    return-object v1

    .line 426
    .end local v1    # "profiletype":Lcom/sec/internal/ims/cmstore/params/ParamVvmUpdate$VvmTypeChange;
    .end local v2    # "type":I
    .end local v3    # "rowId":J
    :cond_b
    :goto_4
    sget-object v1, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getVVMServiceProfileFromBufDb :: param is null"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 427
    return-object v0
.end method

.method public getVVMpayLoadUrlFromBufDb(Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;)Ljava/lang/String;
    .locals 6
    .param p1, "param"    # Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;

    .line 384
    iget-wide v0, p1, Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;->mRowId:J

    .line 385
    .local v0, "rowId":J
    const/4 v2, 0x0

    .line 387
    .local v2, "payloadUrl":Ljava/lang/String;
    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->queryVvmDataBufferDB(J)Landroid/database/Cursor;

    move-result-object v3

    .line 388
    .local v3, "cursor":Landroid/database/Cursor;
    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 389
    :try_start_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 390
    const-string/jumbo v5, "payloadurl"

    .line 391
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 390
    invoke-interface {v3, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v2, v5

    .line 393
    if-nez v2, :cond_0

    .line 394
    const-string v5, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 394
    return-object v5

    .line 387
    :catchall_0
    move-exception v4

    .end local v0    # "rowId":J
    .end local v2    # "payloadUrl":Ljava/lang/String;
    .end local v3    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .end local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :try_start_1
    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 398
    .restart local v0    # "rowId":J
    .restart local v2    # "payloadUrl":Ljava/lang/String;
    .restart local v3    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;
    .restart local p1    # "param":Lcom/sec/internal/ims/cmstore/params/BufferDBChangeParam;
    :catchall_1
    move-exception v5

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v5

    :cond_0
    if-eqz v3, :cond_1

    invoke-static {v4, v3}, Lcom/sec/internal/ims/cmstore/omanetapi/BufferDBTranslation;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 399
    .end local v3    # "cursor":Landroid/database/Cursor;
    :cond_1
    return-object v2
.end method
