.class public final Lcom/sec/internal/ims/options/ContactCache;
.super Ljava/lang/Object;
.source "ContactCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;,
        Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;,
        Lcom/sec/internal/ims/options/ContactCache$ContactObserver;
    }
.end annotation


# static fields
.field private static final DELAY_REFRESH_COUNT:I = 0x12c

.field private static final DELAY_REFRESH_TIME:I = 0x12c

.field private static final LOG_TAG:Ljava/lang/String; = "ContactCache"

.field private static final MAX_COUNT:I = 0x3e8

.field private static final VERBOSE:Z = false


# instance fields
.field private mBackgroundHandler:Landroid/os/Handler;

.field private final mCapabilitiesCacheList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/options/CapabilitiesCache;",
            ">;"
        }
    .end annotation
.end field

.field private mContactCacheHandler:Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

.field private mContactCurCount:I

.field private final mContactList:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/options/Contact;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mCountryCode:Ljava/lang/String;

.field private mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

.field private mIsContactUpdated:Z

.field private mIsLimiting:Z

.field private mIsThrottle:Z

.field private mLastRawId:Ljava/lang/String;

.field private mLastRefreshTimeInMs:J

.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;",
            ">;"
        }
    .end annotation
.end field

.field private mMno:Lcom/sec/internal/ims/util/Mno;

.field private mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

.field private mPrevRefreshTimeInMs:J

.field private final mRemovedNumbers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mResyncRequired:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mStartIndex:I

.field private final mSyncInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

.field private mUserId:I


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 202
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

.method public constructor <init>(Landroid/content/Context;Ljava/util/Map;)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/options/CapabilitiesCache;",
            ">;)V"
        }
    .end annotation

    .line 103
    .local p2, "capabilitiesMapList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/options/CapabilitiesCache;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog;

    const-string v1, "ContactCache"

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    .line 61
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mListeners:Ljava/util/List;

    .line 64
    sget-object v0, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 66
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    .line 67
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    .line 70
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    .line 71
    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCacheHandler:Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

    .line 72
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mCapabilitiesCacheList:Ljava/util/List;

    .line 74
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mResyncRequired:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 75
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mSyncInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 77
    const/4 v1, 0x0

    iput v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mUserId:I

    .line 78
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    .line 79
    iput-wide v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    .line 82
    iput v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    .line 83
    iput v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    .line 84
    iput-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    .line 85
    iput-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsLimiting:Z

    .line 86
    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    .line 87
    iput-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsContactUpdated:Z

    .line 96
    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mBackgroundHandler:Landroid/os/Handler;

    .line 104
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    .line 105
    new-instance v0, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;-><init>(Lcom/sec/internal/ims/options/ContactCache;)V

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCacheHandler:Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

    .line 106
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 107
    .local v1, "phoneId":Ljava/lang/Integer;
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mCapabilitiesCacheList:Ljava/util/List;

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    .end local v1    # "phoneId":Ljava/lang/Integer;
    goto :goto_0

    .line 109
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/sec/internal/ims/options/ContactCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    return v0
.end method

.method static synthetic access$002(Lcom/sec/internal/ims/options/ContactCache;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    return p1
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mResyncRequired:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/options/ContactCache;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    return v0
.end method

.method static synthetic access$1100(Lcom/sec/internal/ims/options/ContactCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->processRemovedContact()Z

    move-result v0

    return v0
.end method

.method static synthetic access$1200(Lcom/sec/internal/ims/options/ContactCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsContactUpdated:Z

    return v0
.end method

.method static synthetic access$1202(Lcom/sec/internal/ims/options/ContactCache;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsContactUpdated:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/List;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mListeners:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/options/ContactCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-boolean v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsLimiting:Z

    return v0
.end method

.method static synthetic access$202(Lcom/sec/internal/ims/options/ContactCache;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # Z

    .line 54
    iput-boolean p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsLimiting:Z

    return p1
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/options/ContactCache;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->processChangeDuringLimiting()V

    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/options/ContactCache;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    return v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/options/ContactCache;I)I
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # I

    .line 54
    iput p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    return p1
.end method

.method static synthetic access$412(Lcom/sec/internal/ims/options/ContactCache;I)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # I

    .line 54
    iget v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    return v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/options/ContactCache;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/options/ContactCache;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;
    .param p1, "x1"    # Ljava/lang/String;

    .line 54
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/options/ContactCache;)V
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->onStartContactSync()V

    return-void
.end method

.method static synthetic access$700(Lcom/sec/internal/ims/options/ContactCache;)Lcom/sec/internal/ims/util/Mno;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    return-object v0
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mSyncInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/options/ContactCache;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 54
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->refresh()Z

    move-result v0

    return v0
.end method

.method private changeE164ByNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "e164number"    # Ljava/lang/String;

    .line 286
    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    .line 287
    const-string v1, "mx"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 288
    :cond_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/ContactCache;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 290
    :cond_1
    return-object p2
.end method

.method private checkNumberAndE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;
    .param p2, "e164number"    # Ljava/lang/String;

    .line 262
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 263
    return-object v0

    .line 266
    :cond_0
    const-string v1, "*67"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "*82"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 267
    :cond_1
    const-string v1, "ContactCache"

    const-string/jumbo v2, "parsing for special character"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 271
    :cond_2
    const-string v1, "#"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "*"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 272
    const-string v1, "N"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 276
    :cond_3
    if-eqz p2, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    .line 277
    const-string v2, "mx"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 278
    :cond_4
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/sec/internal/ims/util/UriUtil;->isValidNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 279
    return-object v0

    .line 282
    :cond_5
    return-object p1

    .line 273
    :cond_6
    :goto_0
    return-object v0
.end method

.method private dumpContactList()V
    .locals 10

    .line 464
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 465
    .local v0, "builder":Ljava/lang/StringBuilder;
    const/4 v1, 0x0

    .line 466
    .local v1, "count":I
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/options/Contact;

    .line 467
    .local v3, "contact":Lcom/sec/internal/ims/options/Contact;
    add-int/lit8 v1, v1, 0x1

    const/16 v4, 0x28

    if-le v1, v4, :cond_0

    .line 468
    goto/16 :goto_2

    .line 470
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ContactId ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/sec/internal/ims/options/Contact;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "    RawId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 471
    invoke-virtual {v3}, Lcom/sec/internal/ims/options/Contact;->getRawId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "    Name: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    invoke-virtual {v3}, Lcom/sec/internal/ims/options/Contact;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 474
    invoke-virtual {v3}, Lcom/sec/internal/ims/options/Contact;->getContactNumberList()Ljava/util/ArrayList;

    move-result-object v5

    .line 475
    .local v5, "numberList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/options/Contact$ContactNumber;>;"
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/sec/internal/ims/options/Contact$ContactNumber;

    .line 476
    .local v7, "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "    Number: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "    E164: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    invoke-virtual {v7}, Lcom/sec/internal/ims/options/Contact$ContactNumber;->getNormalizedNumber()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 478
    .end local v7    # "cn":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    goto :goto_1

    .line 479
    .end local v3    # "contact":Lcom/sec/internal/ims/options/Contact;
    .end local v5    # "numberList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/internal/ims/options/Contact$ContactNumber;>;"
    :cond_1
    goto/16 :goto_0

    .line 480
    :cond_2
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dump:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ContactCache"

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    return-void
.end method

.method private getAllCachedNumber()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 240
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 242
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mCapabilitiesCacheList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 243
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mCapabilitiesCacheList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/CapabilitiesCache;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/CapabilitiesCache;->getCapabilities()Ljava/util/Collection;

    move-result-object v2

    .line 244
    .local v2, "capexList":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/options/Capabilities;>;"
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/ims/options/Capabilities;

    .line 245
    .local v4, "capex":Lcom/sec/ims/options/Capabilities;
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getContactId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 246
    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lcom/sec/ims/options/Capabilities;->getNumber()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    .end local v4    # "capex":Lcom/sec/ims/options/Capabilities;
    :cond_0
    goto :goto_1

    .line 242
    .end local v2    # "capexList":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/options/Capabilities;>;"
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 250
    .end local v1    # "i":I
    :cond_2
    return-object v0
.end method

.method private getAllNumbersInContactDB()Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 644
    const-string v0, "ContactCache"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 645
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 646
    .local v2, "cr":Landroid/content/ContentResolver;
    const-string v3, "data1"

    const-string v4, "data4"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 652
    .local v5, "projection":[Ljava/lang/String;
    sget-object v3, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/options/ContactCache;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v9

    .line 654
    .local v9, "remoteUri":Landroid/net/Uri;
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object v3, v2

    move-object v4, v9

    :try_start_0
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 655
    .local v3, "cur":Landroid/database/Cursor;
    if-nez v3, :cond_1

    .line 656
    :try_start_1
    const-string v4, "getAllNumbersInContactDB: no contact found"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 657
    nop

    .line 692
    if-eqz v3, :cond_0

    :try_start_2
    invoke-static {v10, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 657
    :cond_0
    return-object v10

    .line 659
    :cond_1
    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAllNumbersInContactDB: found "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " contacts."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    const/4 v4, 0x0

    .line 663
    .local v4, "count":I
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-lez v6, :cond_5

    .line 664
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_5

    .line 665
    add-int/lit8 v4, v4, 0x1

    rem-int/lit16 v6, v4, 0x12c
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v6, :cond_2

    .line 667
    const-wide/16 v6, 0x12c

    :try_start_4
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 669
    goto :goto_1

    .line 668
    :catch_0
    move-exception v6

    .line 672
    :cond_2
    :goto_1
    const/4 v6, 0x0

    :try_start_5
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 673
    .local v6, "number":Ljava/lang/String;
    const/4 v7, 0x1

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 680
    .local v7, "e164number":Ljava/lang/String;
    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/options/ContactCache;->checkNumberAndE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v6, v8

    .line 681
    if-nez v6, :cond_3

    .line 682
    goto :goto_0

    .line 685
    :cond_3
    invoke-direct {p0, v6, v7}, Lcom/sec/internal/ims/options/ContactCache;->changeE164ByNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v7, v8

    .line 686
    if-eqz v7, :cond_4

    .line 687
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 689
    .end local v6    # "number":Ljava/lang/String;
    .end local v7    # "e164number":Ljava/lang/String;
    :cond_4
    goto :goto_0

    .line 691
    :cond_5
    nop

    .line 692
    :try_start_6
    invoke-static {v10, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_1

    .line 691
    return-object v1

    .line 654
    .end local v4    # "count":I
    :catchall_0
    move-exception v4

    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v3    # "cur":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v9    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :try_start_7
    throw v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 692
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v3    # "cur":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v9    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catchall_1
    move-exception v6

    if-eqz v3, :cond_6

    :try_start_8
    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v9    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :cond_6
    throw v6
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_1

    .end local v3    # "cur":Landroid/database/Cursor;
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v9    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catch_1
    move-exception v3

    .line 693
    .local v3, "e":Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getAllNumbersInContactDB: Exception "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 694
    invoke-virtual {v3}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 695
    return-object v10
.end method

.method private getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0
    .param p1, "contentUri"    # Landroid/net/Uri;

    .line 460
    return-object p1
.end method

.method private normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "number"    # Ljava/lang/String;

    .line 298
    const-string v0, "[- ()]"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    const-string v1, "US"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 301
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/sec/internal/ims/util/UriGenerator;->getNormalizedUri(Ljava/lang/String;Z)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/sec/internal/ims/util/UriUtil;->parseNumber(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 304
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    if-nez v0, :cond_1

    .line 305
    const-string v1, "ContactCache"

    const-string v2, "normalize: invalid number."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    return-object p1

    .line 308
    :cond_1
    invoke-static {v0}, Lcom/sec/internal/ims/util/UriUtil;->getMsisdnNumber(Lcom/sec/ims/util/ImsUri;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private onStartContactSync()V
    .locals 3

    .line 760
    const-string v0, "ContactCache"

    const-string/jumbo v1, "onStartContactSync : "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mSyncInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    if-nez v1, :cond_0

    .line 762
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mSyncInProgress:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 763
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/ContactCache;->startContactSync()V

    goto :goto_0

    .line 765
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mResyncRequired:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 766
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onStartContactSync : Sync In Progress... Sync will start later, mIsThrottle = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    :goto_0
    return-void
.end method

.method private processChangeDuringLimiting()V
    .locals 21

    .line 516
    move-object/from16 v1, p0

    const-string v2, "ContactCache"

    const-string/jumbo v0, "processChangeDuringLimiting: Start."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    const/4 v3, 0x0

    .line 519
    .local v3, "isRefreshed":Z
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v10

    .line 520
    .local v10, "cr":Landroid/content/ContentResolver;
    const/4 v11, 0x0

    .line 521
    .local v11, "id":Ljava/lang/String;
    const/4 v12, 0x0

    .line 522
    .local v12, "rawId":Ljava/lang/String;
    const/4 v13, 0x0

    .line 523
    .local v13, "name":Ljava/lang/String;
    const/4 v14, 0x0

    .line 524
    .local v14, "number":Ljava/lang/String;
    const/4 v15, 0x0

    .line 526
    .local v15, "e164number":Ljava/lang/String;
    const-string v0, "contact_id"

    const-string/jumbo v4, "raw_contact_id"

    const-string v5, "display_name"

    const-string v6, "data1"

    const-string v7, "data4"

    filled-new-array {v0, v4, v5, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    .line 534
    .local v6, "projection":[Ljava/lang/String;
    const-string v16, "contact_last_updated_timestamp > ?"

    .line 536
    .local v16, "selection":Ljava/lang/String;
    const/4 v0, 0x1

    new-array v8, v0, [Ljava/lang/String;

    iget-wide v4, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    const/4 v9, 0x0

    aput-object v4, v8, v9

    .line 537
    .local v8, "bindArgs":[Ljava/lang/String;
    const-string/jumbo v17, "raw_contact_id"

    .line 539
    .local v17, "order":Ljava/lang/String;
    sget-object v4, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v4}, Lcom/sec/internal/ims/options/ContactCache;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v18

    .line 542
    .local v18, "remoteUri":Landroid/net/Uri;
    move-object v4, v10

    move-object/from16 v5, v18

    move-object/from16 v7, v16

    move-object/from16 v9, v17

    :try_start_0
    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3

    .line 543
    .local v4, "cur":Landroid/database/Cursor;
    const/4 v5, 0x0

    if-nez v4, :cond_1

    .line 544
    :try_start_1
    const-string/jumbo v0, "processChangeDuringLimiting: no contact found"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 606
    if-eqz v4, :cond_0

    :try_start_2
    invoke-static {v5, v4}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .end local v4    # "cur":Landroid/database/Cursor;
    :catch_0
    move-exception v0

    move-object/from16 v20, v6

    goto/16 :goto_7

    .line 545
    .restart local v4    # "cur":Landroid/database/Cursor;
    :cond_0
    :goto_0
    return-void

    .line 542
    :catchall_0
    move-exception v0

    move/from16 v19, v3

    move-object/from16 v20, v6

    move-object v3, v0

    goto/16 :goto_6

    .line 547
    :cond_1
    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 548
    .local v7, "curSize":I
    if-nez v7, :cond_2

    .line 549
    :try_start_4
    const-string/jumbo v0, "processChangeDuringLimiting: found 0, removed"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 550
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/ContactCache;->processRemovedContact()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move-object/from16 v20, v6

    goto/16 :goto_5

    .line 552
    :cond_2
    :try_start_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processChangeDuringLimiting: found "

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 554
    .local v5, "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    :goto_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_7

    .line 555
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v12, v9

    .line 556
    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-le v9, v0, :cond_3

    .line 558
    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "processChangeDuringLimiting: rawId > mLastRawId, rawId = "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ", mLastRawId = "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 561
    move-object/from16 v20, v6

    goto/16 :goto_3

    .line 565
    :cond_3
    const/4 v3, 0x1

    .line 566
    const/4 v0, 0x0

    :try_start_7
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v11, v9

    .line 567
    const/4 v9, 0x2

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object v13, v9

    .line 568
    const/4 v9, 0x3

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 569
    .end local v14    # "number":Ljava/lang/String;
    .local v9, "number":Ljava/lang/String;
    const/4 v14, 0x4

    :try_start_8
    invoke-interface {v4, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object v15, v14

    .line 576
    invoke-direct {v1, v9, v15}, Lcom/sec/internal/ims/options/ContactCache;->checkNumberAndE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 577
    .end local v9    # "number":Ljava/lang/String;
    .restart local v14    # "number":Ljava/lang/String;
    if-nez v14, :cond_4

    .line 578
    const/4 v0, 0x1

    goto :goto_1

    .line 581
    :cond_4
    :try_start_9
    invoke-direct {v1, v14, v15}, Lcom/sec/internal/ims/options/ContactCache;->changeE164ByNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v15, v9

    .line 583
    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/options/Contact;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 584
    .local v9, "contact":Lcom/sec/internal/ims/options/Contact;
    if-nez v9, :cond_5

    .line 585
    :try_start_a
    new-instance v0, Lcom/sec/internal/ims/options/Contact;

    invoke-direct {v0, v11, v12}, Lcom/sec/internal/ims/options/Contact;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    move-object v9, v0

    .line 587
    :cond_5
    :try_start_b
    invoke-virtual {v9, v11}, Lcom/sec/internal/ims/options/Contact;->setId(Ljava/lang/String;)V

    .line 588
    invoke-virtual {v9, v13}, Lcom/sec/internal/ims/options/Contact;->setName(Ljava/lang/String;)V

    .line 590
    new-instance v0, Lcom/sec/internal/ims/options/Contact$ContactNumber;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 591
    if-nez v15, :cond_6

    move/from16 v19, v3

    move-object/from16 v20, v6

    const/4 v3, 0x0

    goto :goto_2

    :cond_6
    move/from16 v19, v3

    .end local v3    # "isRefreshed":Z
    .local v19, "isRefreshed":Z
    :try_start_c
    const-string v3, "[- ()]"
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    move-object/from16 v20, v6

    .end local v6    # "projection":[Ljava/lang/String;
    .local v20, "projection":[Ljava/lang/String;
    :try_start_d
    const-string v6, ""

    invoke-virtual {v15, v3, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-direct {v0, v14, v3}, Lcom/sec/internal/ims/options/Contact$ContactNumber;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    .local v0, "contactNumber":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/options/Contact;->insertContactNumberIntoList(Lcom/sec/internal/ims/options/Contact$ContactNumber;)V

    .line 594
    invoke-interface {v5, v12, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 595
    move/from16 v3, v19

    move-object/from16 v6, v20

    const/4 v0, 0x1

    .end local v0    # "contactNumber":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    .end local v9    # "contact":Lcom/sec/internal/ims/options/Contact;
    goto/16 :goto_1

    .line 542
    .end local v5    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .end local v7    # "curSize":I
    :catchall_1
    move-exception v0

    move-object v3, v0

    goto :goto_6

    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v6    # "projection":[Ljava/lang/String;
    :catchall_2
    move-exception v0

    move-object/from16 v20, v6

    move-object v3, v0

    .end local v6    # "projection":[Ljava/lang/String;
    .restart local v20    # "projection":[Ljava/lang/String;
    goto :goto_6

    .end local v14    # "number":Ljava/lang/String;
    .end local v19    # "isRefreshed":Z
    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v3    # "isRefreshed":Z
    .restart local v6    # "projection":[Ljava/lang/String;
    .local v9, "number":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move/from16 v19, v3

    move-object/from16 v20, v6

    move-object v3, v0

    move-object v14, v9

    .end local v3    # "isRefreshed":Z
    .end local v6    # "projection":[Ljava/lang/String;
    .restart local v19    # "isRefreshed":Z
    .restart local v20    # "projection":[Ljava/lang/String;
    goto :goto_6

    .end local v9    # "number":Ljava/lang/String;
    .end local v19    # "isRefreshed":Z
    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v3    # "isRefreshed":Z
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local v14    # "number":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move/from16 v19, v3

    move-object/from16 v20, v6

    move-object v3, v0

    .end local v3    # "isRefreshed":Z
    .end local v6    # "projection":[Ljava/lang/String;
    .restart local v19    # "isRefreshed":Z
    .restart local v20    # "projection":[Ljava/lang/String;
    goto :goto_6

    .line 554
    .end local v19    # "isRefreshed":Z
    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v3    # "isRefreshed":Z
    .restart local v5    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local v7    # "curSize":I
    :cond_7
    move-object/from16 v20, v6

    .line 597
    .end local v6    # "projection":[Ljava/lang/String;
    .restart local v20    # "projection":[Ljava/lang/String;
    :goto_3
    if-eqz v3, :cond_8

    .line 598
    :try_start_e
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 599
    const-string/jumbo v0, "processChangeDuringLimiting: Done. contact updated."

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 601
    .local v6, "listener":Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;
    invoke-interface {v6}, Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;->onChanged()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 602
    .end local v6    # "listener":Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;
    goto :goto_4

    .line 542
    .end local v5    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .end local v7    # "curSize":I
    :catchall_5
    move-exception v0

    move/from16 v19, v3

    move-object v3, v0

    goto :goto_6

    .line 606
    .restart local v7    # "curSize":I
    :cond_8
    :goto_5
    const/4 v0, 0x0

    :try_start_f
    invoke-static {v0, v4}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_1

    .line 609
    .end local v4    # "cur":Landroid/database/Cursor;
    nop

    .line 610
    return-void

    .line 606
    .end local v7    # "curSize":I
    :catch_1
    move-exception v0

    goto :goto_7

    .line 542
    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v4    # "cur":Landroid/database/Cursor;
    .local v6, "projection":[Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object/from16 v20, v6

    move/from16 v19, v3

    move-object v3, v0

    .end local v3    # "isRefreshed":Z
    .end local v4    # "cur":Landroid/database/Cursor;
    .end local v6    # "projection":[Ljava/lang/String;
    .end local v8    # "bindArgs":[Ljava/lang/String;
    .end local v10    # "cr":Landroid/content/ContentResolver;
    .end local v11    # "id":Ljava/lang/String;
    .end local v12    # "rawId":Ljava/lang/String;
    .end local v13    # "name":Ljava/lang/String;
    .end local v14    # "number":Ljava/lang/String;
    .end local v15    # "e164number":Ljava/lang/String;
    .end local v16    # "selection":Ljava/lang/String;
    .end local v17    # "order":Ljava/lang/String;
    .end local v18    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :goto_6
    :try_start_10
    throw v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 606
    .restart local v4    # "cur":Landroid/database/Cursor;
    .restart local v8    # "bindArgs":[Ljava/lang/String;
    .restart local v10    # "cr":Landroid/content/ContentResolver;
    .restart local v11    # "id":Ljava/lang/String;
    .restart local v12    # "rawId":Ljava/lang/String;
    .restart local v13    # "name":Ljava/lang/String;
    .restart local v14    # "number":Ljava/lang/String;
    .restart local v15    # "e164number":Ljava/lang/String;
    .restart local v16    # "selection":Ljava/lang/String;
    .restart local v17    # "order":Ljava/lang/String;
    .restart local v18    # "remoteUri":Landroid/net/Uri;
    .restart local v19    # "isRefreshed":Z
    .restart local v20    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catchall_7
    move-exception v0

    move-object v5, v0

    if-eqz v4, :cond_9

    :try_start_11
    invoke-static {v3, v4}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v8    # "bindArgs":[Ljava/lang/String;
    .end local v10    # "cr":Landroid/content/ContentResolver;
    .end local v11    # "id":Ljava/lang/String;
    .end local v12    # "rawId":Ljava/lang/String;
    .end local v13    # "name":Ljava/lang/String;
    .end local v14    # "number":Ljava/lang/String;
    .end local v15    # "e164number":Ljava/lang/String;
    .end local v16    # "selection":Ljava/lang/String;
    .end local v17    # "order":Ljava/lang/String;
    .end local v18    # "remoteUri":Landroid/net/Uri;
    .end local v19    # "isRefreshed":Z
    .end local v20    # "projection":[Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :cond_9
    throw v5
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_2

    .end local v4    # "cur":Landroid/database/Cursor;
    .restart local v8    # "bindArgs":[Ljava/lang/String;
    .restart local v10    # "cr":Landroid/content/ContentResolver;
    .restart local v11    # "id":Ljava/lang/String;
    .restart local v12    # "rawId":Ljava/lang/String;
    .restart local v13    # "name":Ljava/lang/String;
    .restart local v14    # "number":Ljava/lang/String;
    .restart local v15    # "e164number":Ljava/lang/String;
    .restart local v16    # "selection":Ljava/lang/String;
    .restart local v17    # "order":Ljava/lang/String;
    .restart local v18    # "remoteUri":Landroid/net/Uri;
    .restart local v19    # "isRefreshed":Z
    .restart local v20    # "projection":[Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catch_2
    move-exception v0

    move/from16 v3, v19

    goto :goto_7

    .end local v19    # "isRefreshed":Z
    .end local v20    # "projection":[Ljava/lang/String;
    .restart local v3    # "isRefreshed":Z
    .restart local v6    # "projection":[Ljava/lang/String;
    :catch_3
    move-exception v0

    move-object/from16 v20, v6

    .line 607
    .end local v6    # "projection":[Ljava/lang/String;
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v20    # "projection":[Ljava/lang/String;
    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processChangeDuringLimiting: Exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    return-void
.end method

.method private processRemovedContact()Z
    .locals 6

    .line 613
    const-string v0, "ContactCache"

    const-string/jumbo v1, "processRemovedContact: Start."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 617
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->getAllCachedNumber()Ljava/util/Map;

    move-result-object v1

    .line 618
    .local v1, "cachedNumbersMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    .line 623
    :cond_0
    invoke-direct {p0}, Lcom/sec/internal/ims/options/ContactCache;->getAllNumbersInContactDB()Ljava/util/List;

    move-result-object v3

    .line 624
    .local v3, "allNumbersInContactDB":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v3, :cond_2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 627
    :cond_1
    const-string/jumbo v4, "processRemovedContact: start remove"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 629
    .local v5, "number":Ljava/lang/String;
    invoke-interface {v1, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 630
    .end local v5    # "number":Ljava/lang/String;
    goto :goto_0

    .line 625
    :cond_2
    :goto_1
    const-string/jumbo v4, "processRemovedContact: No numbers in Contact DB"

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 633
    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "processRemovedContact: Done. "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " numbers removed."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 636
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 637
    const/4 v0, 0x1

    return v0

    .line 639
    :cond_4
    return v2

    .line 619
    .end local v3    # "allNumbersInContactDB":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5
    :goto_2
    const-string/jumbo v3, "processRemovedContact: No cached numbers. return"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 620
    return v2
.end method

.method private refresh()Z
    .locals 24

    .line 315
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 316
    .local v2, "isRefreshed":Z
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    move-object v3, v0

    .line 318
    .local v3, "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "refresh: cc "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "ContactCache"

    invoke-static {v4, v0}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 320
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    .line 321
    .local v11, "cr":Landroid/content/ContentResolver;
    const/4 v12, 0x0

    .line 322
    .local v12, "id":Ljava/lang/String;
    const/4 v13, 0x0

    .line 323
    .local v13, "rawId":Ljava/lang/String;
    const/4 v14, 0x0

    .line 324
    .local v14, "name":Ljava/lang/String;
    const/4 v15, 0x0

    .line 325
    .local v15, "number":Ljava/lang/String;
    const/16 v16, 0x0

    .line 327
    .local v16, "e164number":Ljava/lang/String;
    const-string v5, "contact_id"

    const-string/jumbo v6, "raw_contact_id"

    const-string v7, "display_name"

    const-string v8, "data1"

    const-string v9, "data4"

    const-string v10, "account_type"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v7

    .line 337
    .local v7, "projection":[Ljava/lang/String;
    const-string v17, "contact_last_updated_timestamp > ?"

    .line 339
    .local v17, "selection":Ljava/lang/String;
    const/4 v10, 0x1

    new-array v9, v10, [Ljava/lang/String;

    iget-boolean v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mIsLimiting:Z

    if-eqz v0, :cond_0

    .line 340
    iget-wide v5, v1, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    goto :goto_0

    :cond_0
    iget-wide v5, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    :goto_0
    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    aput-object v0, v9, v8

    .line 341
    .local v9, "bindArgs":[Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "raw_contact_id LIMIT "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    .line 342
    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x3e8

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    .line 344
    .local v18, "order":Ljava/lang/String;
    sget-object v0, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/options/ContactCache;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v19

    .line 346
    .local v19, "remoteUri":Landroid/net/Uri;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "refresh: mStartIndex = "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v1, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ContactCache: refresh: mStartIndex "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 348
    const/high16 v0, 0x12060000

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "N,REFR:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mStartIndex:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 350
    move-object v5, v11

    move-object/from16 v6, v19

    move/from16 v20, v2

    move v2, v8

    .end local v2    # "isRefreshed":Z
    .local v20, "isRefreshed":Z
    move-object/from16 v8, v17

    move-object/from16 v10, v18

    :try_start_0
    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_5

    move-object v5, v0

    .line 351
    .local v5, "cur":Landroid/database/Cursor;
    const/4 v6, 0x0

    if-nez v5, :cond_2

    .line 352
    :try_start_1
    const-string/jumbo v0, "refresh: no contact found"

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
    nop

    .line 451
    if-eqz v5, :cond_1

    :try_start_2
    invoke-static {v6, v5}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .end local v5    # "cur":Landroid/database/Cursor;
    :catch_0
    move-exception v0

    move-object v8, v7

    goto/16 :goto_9

    .line 353
    .restart local v5    # "cur":Landroid/database/Cursor;
    :cond_1
    :goto_1
    return v2

    .line 350
    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object v8, v7

    goto/16 :goto_8

    .line 355
    :cond_2
    :try_start_3
    iget-boolean v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mIsLimiting:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    if-nez v0, :cond_3

    .line 356
    move-object v8, v7

    .end local v7    # "projection":[Ljava/lang/String;
    .local v8, "projection":[Ljava/lang/String;
    :try_start_4
    iget-wide v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    iput-wide v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "refresh: set mPrevRefreshTimeInMs = "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 355
    .end local v8    # "projection":[Ljava/lang/String;
    .restart local v7    # "projection":[Ljava/lang/String;
    :cond_3
    move-object v8, v7

    .line 359
    .end local v7    # "projection":[Ljava/lang/String;
    .restart local v8    # "projection":[Ljava/lang/String;
    :goto_2
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v6

    iput-wide v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    .line 360
    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v0

    iput v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    .line 361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "refresh: found "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " contacts. mLastRefreshTimeInMs = "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "ContactCache: refresh: found "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " contacts."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 364
    const v0, 0x12060001

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "N,REFR:FOUND:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 367
    const/4 v0, 0x0

    .line 368
    .local v0, "count":I
    invoke-interface {v5}, Landroid/database/Cursor;->getCount()I

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    if-lez v6, :cond_c

    .line 369
    const/4 v6, 0x1

    .line 370
    .end local v20    # "isRefreshed":Z
    .local v6, "isRefreshed":Z
    :goto_3
    :try_start_5
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_b

    .line 371
    add-int/lit8 v7, v0, 0x1

    .end local v0    # "count":I
    .local v7, "count":I
    rem-int/lit16 v0, v7, 0x12c
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    if-nez v0, :cond_4

    .line 373
    const-wide/16 v21, 0x12c

    :try_start_6
    invoke-static/range {v21 .. v22}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 375
    goto :goto_4

    .line 350
    .end local v7    # "count":I
    :catchall_1
    move-exception v0

    move-object v2, v0

    move/from16 v20, v6

    goto/16 :goto_8

    .line 374
    .restart local v7    # "count":I
    :catch_1
    move-exception v0

    .line 379
    :cond_4
    :goto_4
    :try_start_7
    invoke-interface {v5, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 380
    const/4 v10, 0x1

    invoke-interface {v5, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 381
    const/4 v0, 0x2

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v14, v0

    .line 382
    const/4 v0, 0x3

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 383
    const/4 v0, 0x4

    invoke-interface {v5, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-object/from16 v16, v0

    .line 387
    nop

    .line 389
    :try_start_8
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-eqz v0, :cond_5

    .line 390
    :try_start_9
    invoke-static {v13}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-gt v0, v2, :cond_5

    .line 392
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "refresh: ContactUpdated, rawId ="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iput-boolean v10, v1, Lcom/sec/internal/ims/options/ContactCache;->mIsContactUpdated:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 396
    :cond_5
    :try_start_a
    iget v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactCurCount:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    if-ne v7, v0, :cond_6

    .line 397
    :try_start_b
    iput-object v13, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    .line 398
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "refresh: mLastRawId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object v0, v1, Lcom/sec/internal/ims/options/ContactCache;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "ContactCache: refresh: mLastRawId = "

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v1, Lcom/sec/internal/ims/options/ContactCache;->mLastRawId:Ljava/lang/String;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 406
    :cond_6
    move-object/from16 v2, v16

    .end local v16    # "e164number":Ljava/lang/String;
    .local v2, "e164number":Ljava/lang/String;
    :try_start_c
    invoke-direct {v1, v15, v2}, Lcom/sec/internal/ims/options/ContactCache;->checkNumberAndE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 407
    if-nez v15, :cond_7

    .line 408
    move-object/from16 v16, v2

    move v0, v7

    const/4 v2, 0x0

    goto/16 :goto_3

    .line 411
    :cond_7
    invoke-direct {v1, v15, v2}, Lcom/sec/internal/ims/options/ContactCache;->changeE164ByNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    .line 413
    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/Contact;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 419
    .local v0, "contact":Lcom/sec/internal/ims/options/Contact;
    if-nez v0, :cond_8

    .line 420
    :try_start_d
    iget-object v10, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/options/Contact;

    move-object v0, v10

    goto :goto_5

    .line 350
    .end local v0    # "contact":Lcom/sec/internal/ims/options/Contact;
    .end local v7    # "count":I
    :catchall_2
    move-exception v0

    move-object/from16 v16, v2

    move/from16 v20, v6

    move-object v2, v0

    goto/16 :goto_8

    .line 424
    .restart local v0    # "contact":Lcom/sec/internal/ims/options/Contact;
    .restart local v7    # "count":I
    :cond_8
    :goto_5
    if-nez v0, :cond_9

    .line 425
    new-instance v10, Lcom/sec/internal/ims/options/Contact;

    invoke-direct {v10, v12, v13}, Lcom/sec/internal/ims/options/Contact;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    move-object v0, v10

    .line 428
    :cond_9
    :try_start_e
    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/options/Contact;->setId(Ljava/lang/String;)V

    .line 429
    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/options/Contact;->setName(Ljava/lang/String;)V

    .line 431
    new-instance v10, Lcom/sec/internal/ims/options/Contact$ContactNumber;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 432
    if-nez v2, :cond_a

    move/from16 v22, v6

    move/from16 v23, v7

    const/4 v6, 0x0

    goto :goto_6

    :cond_a
    move/from16 v22, v6

    .end local v6    # "isRefreshed":Z
    .local v22, "isRefreshed":Z
    :try_start_f
    const-string v6, "[- ()]"

    move/from16 v23, v7

    .end local v7    # "count":I
    .local v23, "count":I
    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_6
    invoke-direct {v10, v15, v6}, Lcom/sec/internal/ims/options/Contact$ContactNumber;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v6, v10

    .line 434
    .local v6, "contactNumber":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/options/Contact;->insertContactNumberIntoList(Lcom/sec/internal/ims/options/Contact$ContactNumber;)V

    .line 442
    invoke-interface {v3, v13, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    .line 443
    move-object/from16 v16, v2

    move/from16 v6, v22

    move/from16 v0, v23

    const/4 v2, 0x0

    .end local v0    # "contact":Lcom/sec/internal/ims/options/Contact;
    .end local v6    # "contactNumber":Lcom/sec/internal/ims/options/Contact$ContactNumber;
    goto/16 :goto_3

    .line 350
    .end local v23    # "count":I
    :catchall_3
    move-exception v0

    move-object/from16 v16, v2

    move/from16 v20, v22

    move-object v2, v0

    goto/16 :goto_8

    .end local v22    # "isRefreshed":Z
    .local v6, "isRefreshed":Z
    :catchall_4
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v16, v2

    move/from16 v20, v22

    move-object v2, v0

    .end local v6    # "isRefreshed":Z
    .restart local v22    # "isRefreshed":Z
    goto :goto_8

    .end local v2    # "e164number":Ljava/lang/String;
    .end local v22    # "isRefreshed":Z
    .restart local v6    # "isRefreshed":Z
    .restart local v16    # "e164number":Ljava/lang/String;
    :catchall_5
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v2, v16

    move/from16 v20, v22

    move-object v2, v0

    .end local v6    # "isRefreshed":Z
    .end local v16    # "e164number":Ljava/lang/String;
    .restart local v2    # "e164number":Ljava/lang/String;
    .restart local v22    # "isRefreshed":Z
    goto :goto_8

    .line 384
    .end local v2    # "e164number":Ljava/lang/String;
    .end local v22    # "isRefreshed":Z
    .restart local v6    # "isRefreshed":Z
    .restart local v7    # "count":I
    .restart local v16    # "e164number":Ljava/lang/String;
    :catch_2
    move-exception v0

    move/from16 v22, v6

    move/from16 v23, v7

    .line 385
    .end local v6    # "isRefreshed":Z
    .end local v7    # "count":I
    .local v0, "e":Ljava/lang/Exception;
    .restart local v22    # "isRefreshed":Z
    .restart local v23    # "count":I
    :try_start_10
    const-string v2, "Exception in cur.getString"

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_6

    .line 386
    move/from16 v6, v22

    move/from16 v0, v23

    const/4 v2, 0x0

    goto/16 :goto_3

    .line 350
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v23    # "count":I
    :catchall_6
    move-exception v0

    move-object v2, v0

    move/from16 v20, v22

    goto :goto_8

    .line 370
    .end local v22    # "isRefreshed":Z
    .local v0, "count":I
    .restart local v6    # "isRefreshed":Z
    :cond_b
    move/from16 v22, v6

    .end local v6    # "isRefreshed":Z
    .restart local v22    # "isRefreshed":Z
    move/from16 v2, v22

    goto :goto_7

    .line 350
    .end local v0    # "count":I
    .end local v22    # "isRefreshed":Z
    .restart local v6    # "isRefreshed":Z
    :catchall_7
    move-exception v0

    move/from16 v22, v6

    move-object v2, v0

    move/from16 v20, v22

    .end local v6    # "isRefreshed":Z
    .restart local v22    # "isRefreshed":Z
    goto :goto_8

    .line 368
    .end local v22    # "isRefreshed":Z
    .restart local v0    # "count":I
    .restart local v20    # "isRefreshed":Z
    :cond_c
    move/from16 v2, v20

    .line 446
    .end local v20    # "isRefreshed":Z
    .local v2, "isRefreshed":Z
    :goto_7
    :try_start_11
    iget-object v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->clear()V

    .line 447
    iget-object v6, v1, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v6, v3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 449
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/options/ContactCache;->dumpContactList()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 450
    nop

    .line 451
    const/4 v6, 0x0

    :try_start_12
    invoke-static {v6, v5}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_12} :catch_3

    .line 450
    return v2

    .line 451
    .end local v0    # "count":I
    .end local v5    # "cur":Landroid/database/Cursor;
    :catch_3
    move-exception v0

    move/from16 v20, v2

    goto :goto_9

    .line 350
    .restart local v5    # "cur":Landroid/database/Cursor;
    :catchall_8
    move-exception v0

    move/from16 v20, v2

    move-object v2, v0

    goto :goto_8

    .end local v2    # "isRefreshed":Z
    .restart local v20    # "isRefreshed":Z
    :catchall_9
    move-exception v0

    move-object v2, v0

    goto :goto_8

    .end local v8    # "projection":[Ljava/lang/String;
    .local v7, "projection":[Ljava/lang/String;
    :catchall_a
    move-exception v0

    move-object v8, v7

    move-object v2, v0

    .end local v3    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .end local v5    # "cur":Landroid/database/Cursor;
    .end local v7    # "projection":[Ljava/lang/String;
    .end local v9    # "bindArgs":[Ljava/lang/String;
    .end local v11    # "cr":Landroid/content/ContentResolver;
    .end local v12    # "id":Ljava/lang/String;
    .end local v13    # "rawId":Ljava/lang/String;
    .end local v14    # "name":Ljava/lang/String;
    .end local v15    # "number":Ljava/lang/String;
    .end local v16    # "e164number":Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .end local v18    # "order":Ljava/lang/String;
    .end local v19    # "remoteUri":Landroid/net/Uri;
    .end local v20    # "isRefreshed":Z
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :goto_8
    :try_start_13
    throw v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    .line 451
    .restart local v3    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .restart local v5    # "cur":Landroid/database/Cursor;
    .restart local v8    # "projection":[Ljava/lang/String;
    .restart local v9    # "bindArgs":[Ljava/lang/String;
    .restart local v11    # "cr":Landroid/content/ContentResolver;
    .restart local v12    # "id":Ljava/lang/String;
    .restart local v13    # "rawId":Ljava/lang/String;
    .restart local v14    # "name":Ljava/lang/String;
    .restart local v15    # "number":Ljava/lang/String;
    .restart local v16    # "e164number":Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    .restart local v18    # "order":Ljava/lang/String;
    .restart local v19    # "remoteUri":Landroid/net/Uri;
    .restart local v20    # "isRefreshed":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catchall_b
    move-exception v0

    move-object v6, v0

    if-eqz v5, :cond_d

    :try_start_14
    invoke-static {v2, v5}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v3    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .end local v8    # "projection":[Ljava/lang/String;
    .end local v9    # "bindArgs":[Ljava/lang/String;
    .end local v11    # "cr":Landroid/content/ContentResolver;
    .end local v12    # "id":Ljava/lang/String;
    .end local v13    # "rawId":Ljava/lang/String;
    .end local v14    # "name":Ljava/lang/String;
    .end local v15    # "number":Ljava/lang/String;
    .end local v16    # "e164number":Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .end local v18    # "order":Ljava/lang/String;
    .end local v19    # "remoteUri":Landroid/net/Uri;
    .end local v20    # "isRefreshed":Z
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :cond_d
    throw v6
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_14} :catch_4

    .end local v5    # "cur":Landroid/database/Cursor;
    .restart local v3    # "contactList":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    .restart local v8    # "projection":[Ljava/lang/String;
    .restart local v9    # "bindArgs":[Ljava/lang/String;
    .restart local v11    # "cr":Landroid/content/ContentResolver;
    .restart local v12    # "id":Ljava/lang/String;
    .restart local v13    # "rawId":Ljava/lang/String;
    .restart local v14    # "name":Ljava/lang/String;
    .restart local v15    # "number":Ljava/lang/String;
    .restart local v16    # "e164number":Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    .restart local v18    # "order":Ljava/lang/String;
    .restart local v19    # "remoteUri":Landroid/net/Uri;
    .restart local v20    # "isRefreshed":Z
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catch_4
    move-exception v0

    goto :goto_9

    .end local v8    # "projection":[Ljava/lang/String;
    .restart local v7    # "projection":[Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object v8, v7

    .line 452
    .end local v7    # "projection":[Ljava/lang/String;
    .local v0, "e":Ljava/lang/RuntimeException;
    .restart local v8    # "projection":[Ljava/lang/String;
    :goto_9
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "refresh: Can not refresh : "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 453
    const v2, 0x12060002

    const-string v4, "N,REFR:ER"

    invoke-static {v2, v4}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 454
    const/4 v2, 0x0

    return v2
.end method


# virtual methods
.method public dump()V
    .locals 2

    .line 882
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Dump of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContactCache"

    invoke-static {v1, v0}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 883
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 884
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mEventLog:Lcom/sec/internal/ims/util/SimpleEventLog;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->dump()V

    .line 885
    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 886
    return-void
.end method

.method public getAndFlushRemovedNumbers()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 256
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 257
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 258
    return-object v0
.end method

.method public getContactProviderStatus()I
    .locals 10

    .line 853
    const-string v0, "ContactCache"

    const/4 v1, -0x1

    .line 854
    .local v1, "providerStatus":I
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 857
    .local v2, "cr":Landroid/content/ContentResolver;
    sget-object v3, Landroid/provider/ContactsContract;->AUTHORITY_URI:Landroid/net/Uri;

    const-string/jumbo v4, "provider_status"

    invoke-static {v3, v4}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    .line 858
    .local v9, "remoteUri":Landroid/net/Uri;
    :try_start_0
    const-string/jumbo v3, "status"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v2

    move-object v4, v9

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .local v3, "cur":Landroid/database/Cursor;
    const/4 v4, 0x0

    .line 859
    if-eqz v3, :cond_0

    .line 860
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 861
    const/4 v5, 0x0

    invoke-interface {v3, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v1, v5

    goto :goto_0

    .line 858
    :catchall_0
    move-exception v4

    .end local v1    # "providerStatus":I
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v3    # "cur":Landroid/database/Cursor;
    .end local v9    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :try_start_2
    throw v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 864
    .restart local v1    # "providerStatus":I
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v3    # "cur":Landroid/database/Cursor;
    .restart local v9    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :catchall_1
    move-exception v5

    :try_start_3
    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "providerStatus":I
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v9    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    throw v5

    .restart local v1    # "providerStatus":I
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v9    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    :cond_0
    :goto_0
    if-eqz v3, :cond_1

    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 867
    .end local v3    # "cur":Landroid/database/Cursor;
    :cond_1
    goto :goto_1

    .line 864
    :catch_0
    move-exception v3

    .line 865
    .local v3, "e":Ljava/lang/Exception;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getContactProviderStatus: Exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 869
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getContactProviderStatus: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 870
    return v1
.end method

.method public getContacts()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/options/Contact;",
            ">;"
        }
    .end annotation

    .line 214
    new-instance v0, Ljava/util/HashMap;

    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 215
    .local v0, "contacts":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/sec/internal/ims/options/Contact;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 216
    return-object v0
.end method

.method public getNumberlistByContactId(Ljava/lang/String;)Ljava/util/List;
    .locals 14
    .param p1, "contactId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 159
    const-string v0, "ContactCache"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 160
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 161
    .local v2, "cr":Landroid/content/ContentResolver;
    const-string v3, "data1"

    const-string v4, "data4"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v5

    .line 167
    .local v5, "projection":[Ljava/lang/String;
    const-string v9, "contact_id = ?"

    .line 168
    .local v9, "selection":Ljava/lang/String;
    const/4 v10, 0x1

    new-array v7, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    aput-object p1, v7, v11

    .line 170
    .local v7, "bindArgs":[Ljava/lang/String;
    sget-object v3, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/options/ContactCache;->getRemoteUriwithUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v12

    .line 172
    .local v12, "remoteUri":Landroid/net/Uri;
    const/4 v8, 0x0

    const/4 v13, 0x0

    move-object v3, v2

    move-object v4, v12

    move-object v6, v9

    :try_start_0
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    .local v3, "cur":Landroid/database/Cursor;
    if-nez v3, :cond_1

    .line 174
    :try_start_1
    const-string v4, "getNumberlistByContactId: no contact found"

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 175
    nop

    .line 202
    if-eqz v3, :cond_0

    :try_start_2
    invoke-static {v13, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 175
    :cond_0
    return-object v13

    .line 177
    :cond_1
    :try_start_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getNumberlistByContactId: found "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " contacts."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-lez v4, :cond_4

    .line 181
    :goto_0
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 182
    invoke-interface {v3, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 183
    .local v4, "number":Ljava/lang/String;
    invoke-interface {v3, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 190
    .local v6, "e164number":Ljava/lang/String;
    invoke-direct {p0, v4, v6}, Lcom/sec/internal/ims/options/ContactCache;->checkNumberAndE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v4, v8

    .line 191
    if-nez v4, :cond_2

    .line 192
    goto :goto_0

    .line 195
    :cond_2
    invoke-direct {p0, v4, v6}, Lcom/sec/internal/ims/options/ContactCache;->changeE164ByNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v6, v8

    .line 196
    if-eqz v6, :cond_3

    .line 197
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 199
    .end local v4    # "number":Ljava/lang/String;
    .end local v6    # "e164number":Ljava/lang/String;
    :cond_3
    goto :goto_0

    .line 201
    :cond_4
    nop

    .line 202
    :try_start_4
    invoke-static {v13, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 201
    return-object v1

    .line 172
    :catchall_0
    move-exception v4

    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v3    # "cur":Landroid/database/Cursor;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v7    # "bindArgs":[Ljava/lang/String;
    .end local v9    # "selection":Ljava/lang/String;
    .end local v12    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    .end local p1    # "contactId":Ljava/lang/String;
    :try_start_5
    throw v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 202
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v3    # "cur":Landroid/database/Cursor;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v7    # "bindArgs":[Ljava/lang/String;
    .restart local v9    # "selection":Ljava/lang/String;
    .restart local v12    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    .restart local p1    # "contactId":Ljava/lang/String;
    :catchall_1
    move-exception v6

    if-eqz v3, :cond_5

    :try_start_6
    invoke-static {v4, v3}, Lcom/sec/internal/ims/options/ContactCache;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v2    # "cr":Landroid/content/ContentResolver;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v7    # "bindArgs":[Ljava/lang/String;
    .end local v9    # "selection":Ljava/lang/String;
    .end local v12    # "remoteUri":Landroid/net/Uri;
    .end local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    .end local p1    # "contactId":Ljava/lang/String;
    :cond_5
    throw v6
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    .end local v3    # "cur":Landroid/database/Cursor;
    .restart local v1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v2    # "cr":Landroid/content/ContentResolver;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v7    # "bindArgs":[Ljava/lang/String;
    .restart local v9    # "selection":Ljava/lang/String;
    .restart local v12    # "remoteUri":Landroid/net/Uri;
    .restart local p0    # "this":Lcom/sec/internal/ims/options/ContactCache;
    .restart local p1    # "contactId":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 203
    .local v3, "e":Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getNumberlistByContactId: Exception "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    invoke-virtual {v3}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 205
    return-object v13
.end method

.method public isReady()Z
    .locals 4

    .line 155
    iget-wide v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public registerListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    return-void
.end method

.method public resetRefreshTime()V
    .locals 2

    .line 848
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    .line 849
    iput-wide v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    .line 850
    return-void
.end method

.method public sendMessageContactSync()V
    .locals 4

    .line 726
    const-string v0, "ContactCache"

    const-string/jumbo v1, "sendMessageContactSync: Try contact sync after 3 sec."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCacheHandler:Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->removeMessages(I)V

    .line 728
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactCacheHandler:Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Lcom/sec/internal/ims/options/ContactCache$ContactCacheHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 730
    return-void
.end method

.method public setMno(Lcom/sec/internal/ims/util/Mno;)V
    .locals 3
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 837
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setMno: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContactCache"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 838
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 840
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    if-eqz v0, :cond_0

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-eq v0, v2, :cond_0

    .line 842
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {v0}, Lcom/sec/internal/ims/util/Mno;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    .line 843
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setMno: mCountryCode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 845
    :cond_0
    return-void
.end method

.method public setThrottleContactSync(Z)V
    .locals 2
    .param p1, "isThrottle"    # Z

    .line 488
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mBackgroundHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 489
    return-void

    .line 491
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/options/ContactCache$1;

    invoke-direct {v1, p0, p1}, Lcom/sec/internal/ims/options/ContactCache$1;-><init>(Lcom/sec/internal/ims/options/ContactCache;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 513
    return-void
.end method

.method public setUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V
    .locals 0
    .param p1, "uriGenerator"    # Lcom/sec/internal/ims/util/UriGenerator;

    .line 484
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mUriGenerator:Lcom/sec/internal/ims/util/UriGenerator;

    .line 485
    return-void
.end method

.method public start()V
    .locals 6

    .line 120
    const-string v0, "ContactCache"

    const-string/jumbo v1, "start:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mIsThrottle:Z

    .line 122
    new-instance v2, Landroid/os/HandlerThread;

    const-string v3, "BackgroundHandler"

    const/16 v4, 0xa

    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 124
    .local v2, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 125
    new-instance v3, Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/sec/internal/ims/options/ContactCache;->mBackgroundHandler:Landroid/os/Handler;

    .line 127
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    if-nez v3, :cond_0

    .line 128
    new-instance v3, Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    new-instance v4, Landroid/os/Handler;

    invoke-direct {v4}, Landroid/os/Handler;-><init>()V

    invoke-direct {v3, p0, v4}, Lcom/sec/internal/ims/options/ContactCache$ContactObserver;-><init>(Lcom/sec/internal/ims/options/ContactCache;Landroid/os/Handler;)V

    iput-object v3, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    .line 129
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "start: Contact observer for userId "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/sec/internal/ims/options/ContactCache;->mUserId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-static {}, Lcom/sec/ims/extensions/Extensions$ActivityManager;->getCurrentUser()I

    move-result v0

    iput v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mUserId:I

    .line 132
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    .line 133
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v3, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    iget-object v4, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    iget v5, p0, Lcom/sec/internal/ims/options/ContactCache;->mUserId:I

    .line 132
    invoke-static {v0, v3, v1, v4, v5}, Lcom/sec/ims/extensions/Extensions$ContentResolver;->registerContentObserver(Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 137
    goto :goto_0

    .line 135
    :catch_0
    move-exception v0

    .line 139
    :cond_0
    :goto_0
    return-void
.end method

.method public startContactSync()V
    .locals 1

    .line 833
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/options/ContactCache;->startContactSync(Lcom/sec/internal/ims/util/Mno;)V

    .line 834
    return-void
.end method

.method public startContactSync(Lcom/sec/internal/ims/util/Mno;)V
    .locals 2
    .param p1, "mno"    # Lcom/sec/internal/ims/util/Mno;

    .line 772
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startContactSync: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContactCache"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 773
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache;->mMno:Lcom/sec/internal/ims/util/Mno;

    .line 774
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mBackgroundHandler:Landroid/os/Handler;

    if-nez v0, :cond_0

    .line 775
    return-void

    .line 777
    :cond_0
    new-instance v1, Lcom/sec/internal/ims/options/ContactCache$2;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/ContactCache$2;-><init>(Lcom/sec/internal/ims/options/ContactCache;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 830
    return-void
.end method

.method public stop()V
    .locals 2

    .line 142
    const-string v0, "ContactCache"

    const-string/jumbo v1, "stop:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 145
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mObserver:Lcom/sec/internal/ims/options/ContactCache$ContactObserver;

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mContactList:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mRemovedNumbers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 150
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mLastRefreshTimeInMs:J

    .line 151
    iput-wide v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mPrevRefreshTimeInMs:J

    .line 152
    return-void
.end method

.method public unregisterListener(Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 117
    return-void
.end method
