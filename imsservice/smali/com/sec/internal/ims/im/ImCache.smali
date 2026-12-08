.class public Lcom/sec/internal/ims/im/ImCache;
.super Ljava/lang/Object;
.source "ImCache.java"


# annotations
.annotation build Landroid/annotation/SuppressLint;
    value = {
        "UseSparseArrays"
    }
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/im/ImCache$ImCacheAction;
    }
.end annotation


# static fields
.field private static final DEFAULT_MAX_CONCURRENT_SESSION:I = 0x64

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MAX_CACHED_SESSION:I = 0x1f4

.field private static final MAX_EVENT_LOGS:I = 0xbb8

.field private static final MAX_MESSAGE_DUMP:I = 0x32

.field private static sInstance:Lcom/sec/internal/ims/im/ImCache;


# instance fields
.field date:Ljava/util/Date;

.field private final mActiveSessions:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation
.end field

.field private final mChatbotRoleUris:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;"
        }
    .end annotation
.end field

.field private final mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private final mImSessions:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation
.end field

.field private mIsChatbotRoleUrisLoaded:Z

.field private mIsLoaded:Z

.field private final mListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/IImCacheActionListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mObserver:Ljava/util/Observer;

.field private final mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

.field private mPersister:Lcom/sec/internal/ims/im/ImPersister;

.field timeFormat:Ljava/text/SimpleDateFormat;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    const-class v0, Lcom/sec/internal/ims/im/ImCache;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Lcom/sec/internal/ims/im/ImCache$1;

    const/16 v1, 0x1f4

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImCache$1;-><init>(Lcom/sec/internal/ims/im/ImCache;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    .line 106
    new-instance v0, Lcom/sec/internal/ims/im/ImCache$2;

    const/16 v1, 0x64

    invoke-direct {v0, p0, v1}, Lcom/sec/internal/ims/im/ImCache$2;-><init>(Lcom/sec/internal/ims/im/ImCache;I)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    .line 118
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0xbb8

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 121
    new-instance v0, Lcom/sec/internal/ims/im/MessageMap;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/MessageMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    .line 124
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    .line 127
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->timeFormat:Ljava/text/SimpleDateFormat;

    .line 128
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->date:Ljava/util/Date;

    .line 205
    new-instance v0, Lcom/sec/internal/ims/im/-$$Lambda$ImCache$paWCqkyduOTtuda1Zwhq9JHaoSU;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/im/-$$Lambda$ImCache$paWCqkyduOTtuda1Zwhq9JHaoSU;-><init>(Lcom/sec/internal/ims/im/ImCache;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mObserver:Ljava/util/Observer;

    .line 152
    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 63
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/sec/internal/ims/im/ImCache;)Lcom/sec/internal/ims/im/ImPersister;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImCache;

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    return-object v0
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/im/ImCache;Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImCache;
    .param p1, "x1"    # Lcom/sec/internal/ims/im/ChatData;

    .line 63
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->createSession(Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/im/ImCache;)Landroid/util/LruCache;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/im/ImCache;

    .line 63
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    return-object v0
.end method

.method private cloudParticipantTranslation(Landroid/content/ContentValues;)Lcom/sec/internal/ims/im/ImParticipant;
    .locals 3
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 1194
    const-string v0, "chat_id"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1195
    .local v0, "chatId":Ljava/lang/String;
    nop

    .line 1196
    const-string/jumbo v1, "uri"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1195
    invoke-static {v1}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v1

    .line 1200
    .local v1, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v2, Lcom/sec/internal/ims/im/ImParticipant;

    invoke-direct {v2, v0, v1}, Lcom/sec/internal/ims/im/ImParticipant;-><init>(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)V

    return-object v2
.end method

.method private cloudSessionTranslation(Landroid/content/ContentValues;)Lcom/sec/internal/ims/im/ChatData;
    .locals 24
    .param p1, "cv"    # Landroid/content/ContentValues;

    .line 1160
    move-object/from16 v0, p1

    const-string v1, "chat_id"

    invoke-virtual {v0, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1161
    .local v1, "chatId":Ljava/lang/String;
    const-string/jumbo v2, "own_sim_imsi"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 1163
    .local v14, "ownNumber":Ljava/lang/String;
    const-string v2, "direction"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 1164
    .local v2, "direction":Ljava/lang/Integer;
    if-nez v2, :cond_0

    .line 1165
    sget-object v3, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v15, v2

    goto :goto_0

    .line 1164
    :cond_0
    move-object v15, v2

    .line 1167
    .end local v2    # "direction":Ljava/lang/Integer;
    .local v15, "direction":Ljava/lang/Integer;
    :goto_0
    const-string v2, "conversation_id"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    .line 1169
    .local v16, "convId":Ljava/lang/String;
    const-string v2, "contribution_id"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 1171
    .local v17, "contrId":Ljava/lang/String;
    const-string v2, "is_group_chat"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1172
    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    move/from16 v18, v2

    .line 1173
    .local v18, "is_group_chat":Z
    const-string/jumbo v2, "subject"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 1174
    .local v19, "subject":Ljava/lang/String;
    const-string v20, ""

    .line 1175
    .local v20, "ownGroupAlias":Ljava/lang/String;
    nop

    .line 1176
    const-string/jumbo v2, "preferred_uri"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1175
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v21

    .line 1177
    .local v21, "preferredline":Lcom/sec/ims/util/ImsUri;
    const-string v2, "chat_type"

    invoke-virtual {v0, v2}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 1178
    .local v2, "chatType":Ljava/lang/Integer;
    if-nez v2, :cond_3

    .line 1179
    if-eqz v18, :cond_2

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->PARTICIPANT_BASED_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v3

    goto :goto_2

    .line 1180
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->getId()I

    move-result v3

    .line 1179
    :goto_2
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v22, v2

    goto :goto_3

    .line 1178
    :cond_3
    move-object/from16 v22, v2

    .line 1182
    .end local v2    # "chatType":Ljava/lang/Integer;
    .local v22, "chatType":Ljava/lang/Integer;
    :goto_3
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "set own sim imsi: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v4, "sim_imsi"

    invoke-virtual {v0, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1183
    new-instance v23, Lcom/sec/internal/ims/im/ChatData;

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/im/ChatData$ChatType;->fromId(I)Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v7

    .line 1184
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImDirection;->fromId(I)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v8

    invoke-virtual {v0, v4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    move-object/from16 v2, v23

    move-object v3, v1

    move-object v4, v14

    move-object/from16 v5, v20

    move-object/from16 v6, v19

    move-object/from16 v9, v16

    move-object/from16 v10, v17

    move-object/from16 v11, v21

    invoke-direct/range {v2 .. v13}, Lcom/sec/internal/ims/im/ChatData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;)V

    .line 1183
    return-object v23
.end method

.method private declared-synchronized createSession(Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession;
    .locals 8
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    monitor-enter p0

    .line 436
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 437
    .local v0, "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryParticipantSet(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImParticipant;

    .line 438
    .local v2, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 440
    .end local v2    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 442
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v1

    .line 443
    .local v1, "phoneId":I
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Load participants: size()="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    invoke-static {}, Lcom/sec/internal/ims/util/IMSLog;->isShipBuild()Z

    move-result v2

    if-nez v2, :cond_1

    .line 445
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Load participants: values()="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->CPM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v2, v3, :cond_4

    .line 451
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    .line 452
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/im/ChatData;->setConversationId(Ljava/lang/String;)V

    .line 454
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 455
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->isGroupChat()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 456
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v2

    .line 455
    :goto_1
    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/im/ChatData;->setContributionId(Ljava/lang/String;)V

    goto :goto_2

    .line 458
    :cond_4
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 459
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/im/ChatData;->setContributionId(Ljava/lang/String;)V

    .line 462
    :cond_5
    :goto_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->loadPendingMessages(Lcom/sec/internal/ims/im/ChatData;)V

    .line 463
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 465
    .local v2, "needToRevokeMessages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->getChatRevokeTimer()I

    move-result v3

    if-lez v3, :cond_6

    .line 466
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->loadMessageListForRevoke(Lcom/sec/internal/ims/im/ChatData;)Ljava/util/List;

    move-result-object v3

    .line 467
    .local v3, "messageListForRevoke":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/MessageBase;

    .line 468
    .local v5, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 469
    nop

    .end local v5    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_3

    .line 472
    .end local v3    # "messageListForRevoke":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_6
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 474
    new-instance v3, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v3}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    .line 475
    .local v3, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 476
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 477
    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 479
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 480
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 481
    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 482
    invoke-virtual {v4, p1}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatData(Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 483
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->participants(Ljava/util/Map;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 484
    invoke-virtual {v4, v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->needToRevokeMessages(Ljava/util/Map;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 485
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v4

    .line 486
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 475
    monitor-exit p0

    return-object v4

    .line 435
    .end local v0    # "participants":Ljava/util/Map;, "Ljava/util/Map<Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImParticipant;>;"
    .end local v1    # "phoneId":I
    .end local v2    # "needToRevokeMessages":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v3    # "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    .end local p1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static getContentType(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    .param p0, "file"    # Ljava/io/File;

    .line 2397
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 2398
    .local v0, "fileName":Ljava/lang/String;
    invoke-static {v0}, Lcom/sec/internal/ims/im/ImCache;->getContentTypeFromFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2399
    .local v1, "contentType":Ljava/lang/String;
    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 2401
    .local v2, "extension":Ljava/lang/String;
    if-nez v1, :cond_0

    invoke-static {v2}, Lcom/sec/internal/ims/im/ImCache;->isMetaDataExtension(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2402
    invoke-static {p0}, Lcom/sec/internal/ims/util/MetaDataUtil;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 2405
    :cond_0
    if-nez v1, :cond_1

    .line 2406
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v4, "ContentTypeTranslator error: UNKNOWN TYPE"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2407
    const-string v1, "application/octet-stream"

    .line 2410
    :cond_1
    return-object v1
.end method

.method private static getContentTypeFromFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p0, "fileName"    # Ljava/lang/String;

    .line 2421
    const/4 v0, 0x0

    .line 2422
    .local v0, "contentType":Ljava/lang/String;
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 2424
    .local v1, "extension":Ljava/lang/String;
    invoke-static {v1}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->isTranslationDefined(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2425
    invoke-static {v1}, Lcom/sec/internal/ims/translate/ContentTypeTranslator;->translate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2428
    :cond_0
    return-object v0
.end method

.method private getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;
    .locals 1

    .line 557
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v0

    return-object v0
.end method

.method public static declared-synchronized getInstance()Lcom/sec/internal/ims/im/ImCache;
    .locals 2

    const-class v0, Lcom/sec/internal/ims/im/ImCache;

    monitor-enter v0

    .line 142
    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->sInstance:Lcom/sec/internal/ims/im/ImCache;

    if-nez v1, :cond_0

    .line 143
    new-instance v1, Lcom/sec/internal/ims/im/ImCache;

    invoke-direct {v1}, Lcom/sec/internal/ims/im/ImCache;-><init>()V

    sput-object v1, Lcom/sec/internal/ims/im/ImCache;->sInstance:Lcom/sec/internal/ims/im/ImCache;

    .line 145
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->sInstance:Lcom/sec/internal/ims/im/ImCache;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 141
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private handleDeleteFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V
    .locals 5
    .param p1, "ftMsg"    # Lcom/sec/internal/ims/im/FtMessage;

    .line 2487
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleDeleteFtMessage: msgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " direction:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2488
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " transferState:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2489
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2487
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2490
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->removeAutoResumeFileTimer()V

    .line 2491
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 2492
    sget-object v0, Lcom/sec/internal/ims/im/CancelReason;->CANCELED_BY_SYSTEM:Lcom/sec/internal/ims/im/CancelReason;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/FtMessage;->cancelTransfer(Lcom/sec/internal/ims/im/CancelReason;)V

    .line 2495
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v0, v1, :cond_1

    .line 2496
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->deleteFile()Z

    move-result v0

    .line 2497
    .local v0, "isFileDeleted":Z
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->deleteThumbnail()Z

    move-result v1

    .line 2498
    .local v1, "isThumbnailDeleted":Z
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/FtMessage;->getId()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " isDeleted:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " isThumbnailDeleted:"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2502
    .end local v0    # "isFileDeleted":Z
    .end local v1    # "isThumbnailDeleted":Z
    :cond_1
    return-void
.end method

.method private static isMetaDataExtension(Ljava/lang/String;)Z
    .locals 1
    .param p0, "extension"    # Ljava/lang/String;

    .line 2438
    const-string v0, "3gp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2439
    const-string v0, "heic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 2438
    :goto_1
    return v0
.end method

.method private declared-synchronized loadChatbotRoleUris()V
    .locals 3

    monitor-enter p0

    .line 2894
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadChatbotRoleUris: mIsChatbotRoleUrisLoaded="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, "mIsLoaded="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2896
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    if-eqz v0, :cond_0

    .line 2897
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 2898
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImPersister;->queryChatbotRoleUris()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2899
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2901
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    monitor-exit p0

    return-void

    .line 2893
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 5
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    monitor-enter p0

    .line 1427
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->queryImImdnRecRoute(Lcom/sec/internal/ims/im/MessageBase;)Ljava/util/List;

    move-result-object v0

    .line 1428
    .local v0, "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getOwnIMSI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v1

    .line 1429
    .local v1, "phoneId":I
    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->setImdnRecRouteList(Ljava/util/List;)V

    .line 1430
    instance-of v2, p1, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-nez v2, :cond_1

    instance-of v2, p1, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1433
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    goto :goto_1

    .line 1431
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v3

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    .line 1435
    :goto_1
    instance-of v2, p1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_2

    .line 1436
    move-object v2, p1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    .line 1437
    .local v2, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/FtMessage;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByChatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    .line 1438
    .local v3, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-eqz v3, :cond_2

    .line 1439
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->isGroupChat()Z

    move-result v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/im/FtMessage;->setIsGroupChat(Z)V

    .line 1440
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/im/FtMessage;->setContributionId(Ljava/lang/String;)V

    .line 1441
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/sec/internal/ims/im/FtMessage;->setConversationId(Ljava/lang/String;)V

    .line 1444
    .end local v2    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v3    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :cond_2
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1445
    monitor-exit p0

    return-object p1

    .line 1426
    .end local v0    # "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    .end local v1    # "phoneId":I
    .end local p1    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private loadMessageListForRevoke(Lcom/sec/internal/ims/im/ChatData;)Ljava/util/List;
    .locals 6
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ChatData;",
            ")",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->queryMessagesIdsForRevoke(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 528
    .local v0, "needToRevokeMessages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "revoke messages count:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 530
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 531
    .local v1, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 533
    .local v2, "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 534
    .local v4, "id":I
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/MessageMap;->containsKey(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 535
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 537
    :cond_0
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 539
    .end local v4    # "id":I
    :goto_1
    goto :goto_0

    .line 541
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    .line 542
    .local v4, "m":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/MessageMap;->put(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 543
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/ImPersister;->queryImImdnRecRoute(Lcom/sec/internal/ims/im/MessageBase;)Ljava/util/List;

    move-result-object v5

    .line 544
    .local v5, "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/MessageBase;->setImdnRecRouteList(Ljava/util/List;)V

    .line 545
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 546
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 547
    .end local v4    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v5    # "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    goto :goto_2

    .line 548
    :cond_2
    return-object v1
.end method

.method private loadPendingMessages(Lcom/sec/internal/ims/im/ChatData;)V
    .locals 9
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;

    .line 490
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->queryPendingMessageIds(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 491
    .local v0, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pending messages count:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v1

    .line 494
    .local v1, "phoneId":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 495
    .local v2, "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 496
    .local v4, "id":I
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v6

    .line 497
    .local v6, "m":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v6, :cond_2

    .line 498
    instance-of v7, v6, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-nez v7, :cond_1

    instance-of v7, v6, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v7, :cond_0

    goto :goto_1

    .line 501
    :cond_0
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v7, v5, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    goto :goto_2

    .line 499
    :cond_1
    :goto_1
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v5, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v7

    invoke-virtual {v5, v7, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    goto :goto_2

    .line 504
    :cond_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    .end local v4    # "id":I
    .end local v6    # "m":Lcom/sec/internal/ims/im/MessageBase;
    :goto_2
    goto :goto_0

    .line 507
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    .line 508
    .local v4, "m":Lcom/sec/internal/ims/im/MessageBase;
    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/ImPersister;->queryImImdnRecRoute(Lcom/sec/internal/ims/im/MessageBase;)Ljava/util/List;

    move-result-object v6

    .line 509
    .local v6, "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    invoke-virtual {v4, v6}, Lcom/sec/internal/ims/im/MessageBase;->setImdnRecRouteList(Ljava/util/List;)V

    .line 510
    instance-of v7, v4, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    if-nez v7, :cond_5

    instance-of v7, v4, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    if-eqz v7, :cond_4

    goto :goto_4

    .line 513
    :cond_4
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v7, v5, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    goto :goto_5

    .line 511
    :cond_5
    :goto_4
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImConfig;->isFtHttpOverDefaultPdn()Z

    move-result v8

    invoke-virtual {v7, v8, v1}, Lcom/sec/internal/ims/im/ImModule;->getNetwork(ZI)Landroid/net/Network;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/im/MessageBase;->setNetwork(Landroid/net/Network;)V

    .line 515
    :goto_5
    instance-of v7, v4, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v7, :cond_6

    .line 516
    move-object v7, v4

    check-cast v7, Lcom/sec/internal/ims/im/FtMessage;

    .line 517
    .local v7, "message":Lcom/sec/internal/ims/im/FtMessage;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->isGroupChat()Z

    move-result v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage;->setIsGroupChat(Z)V

    .line 518
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getContributionId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage;->setContributionId(Ljava/lang/String;)V

    .line 519
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/sec/internal/ims/im/FtMessage;->setConversationId(Ljava/lang/String;)V

    .line 521
    .end local v7    # "message":Lcom/sec/internal/ims/im/FtMessage;
    :cond_6
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 522
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v7, v4}, Lcom/sec/internal/ims/im/MessageMap;->put(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 523
    .end local v4    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v6    # "imdnRecRoute":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/ImImdnRecRoute;>;"
    goto :goto_3

    .line 524
    :cond_7
    return-void
.end method

.method private matchConversationIdAndPreferredUri(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 3
    .param p1, "conversationId"    # Ljava/lang/String;
    .param p2, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 819
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    sget-object v2, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {p2, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 820
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 821
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 820
    :goto_0
    return v0

    .line 824
    :cond_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 825
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    .line 824
    :goto_1
    return v0
.end method

.method private matchParticipantsAndPreferredUri(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImSession;)Z
    .locals 3
    .param p2, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/ims/util/ImsUri;",
            "Lcom/sec/internal/ims/im/ImSession;",
            ")Z"
        }
    .end annotation

    .line 799
    .local p1, "localParticipants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    sget-object v2, Lcom/sec/ims/util/ImsUri;->EMPTY:Lcom/sec/ims/util/ImsUri;

    invoke-virtual {p2, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 800
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 801
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/sec/ims/util/ImsUri;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 800
    :goto_0
    return v0

    .line 804
    :cond_1
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsUri()Ljava/util/Set;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 805
    invoke-virtual {p3}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    .line 804
    :goto_1
    return v0
.end method

.method private registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 1
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2671
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 2672
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2673
    return-void
.end method

.method private registerObserver(Ljava/util/Observable;)V
    .locals 1
    .param p1, "observable"    # Ljava/util/Observable;

    .line 193
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mObserver:Ljava/util/Observer;

    invoke-virtual {p1, v0}, Ljava/util/Observable;->addObserver(Ljava/util/Observer;)V

    .line 194
    return-void
.end method

.method private registerParticipant(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 2742
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 2743
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 2744
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 2745
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImCache;->updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2746
    return-void
.end method

.method private registerSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 2643
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    .line 2644
    .local v0, "chatData":Lcom/sec/internal/ims/im/ChatData;
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->registerObserver(Ljava/util/Observable;)V

    .line 2645
    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->INSERTED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2646
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2647
    return-void
.end method

.method private unregisterMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2715
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {p1, v0}, Lcom/sec/internal/ims/im/MessageBase;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2716
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->unregisterObserver(Ljava/util/Observable;)V

    .line 2717
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/MessageMap;->remove(I)V

    .line 2718
    return-void
.end method

.method private unregisterMessage(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;)V"
        }
    .end annotation

    .line 2728
    .local p1, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImCache;->updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2729
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 2730
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->unregisterObserver(Ljava/util/Observable;)V

    .line 2731
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/MessageMap;->remove(I)V

    .line 2732
    .end local v1    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_0

    .line 2733
    :cond_0
    return-void
.end method

.method private unregisterObserver(Ljava/util/Observable;)V
    .locals 1
    .param p1, "observable"    # Ljava/util/Observable;

    .line 202
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mObserver:Ljava/util/Observer;

    invoke-virtual {p1, v0}, Ljava/util/Observable;->deleteObserver(Ljava/util/Observer;)V

    .line 203
    return-void
.end method

.method private unregisterParticipant(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 2755
    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImCache;->updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2756
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 2757
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->unregisterObserver(Ljava/util/Observable;)V

    .line 2758
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 2759
    :cond_0
    return-void
.end method

.method private unregisterSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 3
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 2657
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatData()Lcom/sec/internal/ims/im/ChatData;

    move-result-object v0

    .line 2658
    .local v0, "chatData":Lcom/sec/internal/ims/im/ChatData;
    sget-object v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->DELETED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ChatData;->triggerObservers(Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 2659
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->unregisterObserver(Ljava/util/Observable;)V

    .line 2660
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2661
    return-void
.end method

.method private updateChat(Lcom/sec/internal/ims/im/ChatData;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 1
    .param p1, "chatData"    # Lcom/sec/internal/ims/im/ChatData;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 224
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateChat(Lcom/sec/internal/ims/im/ChatData;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 225
    return-void
.end method

.method private updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
    .param p1, "message"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 234
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 235
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 236
    .local v1, "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/im/IImCacheActionListener;->updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 237
    .end local v1    # "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    goto :goto_0

    .line 238
    :cond_0
    return-void
.end method

.method private updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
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

    .line 248
    .local p1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/MessageBase;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 249
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 250
    .local v1, "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/im/IImCacheActionListener;->updateMessage(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 251
    .end local v1    # "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    goto :goto_0

    .line 252
    :cond_0
    return-void
.end method

.method private updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;
    .param p2, "action"    # Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    .line 261
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 262
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 263
    .local v1, "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/im/IImCacheActionListener;->updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 264
    .end local v1    # "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    goto :goto_0

    .line 265
    :cond_0
    return-void
.end method

.method private updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    .locals 2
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

    .line 275
    .local p1, "list":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 277
    .local v1, "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    invoke-interface {v1, p1, p2}, Lcom/sec/internal/ims/im/IImCacheActionListener;->updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    .line 278
    .end local v1    # "listener":Lcom/sec/internal/ims/im/IImCacheActionListener;
    goto :goto_0

    .line 279
    :cond_0
    return-void
.end method


# virtual methods
.method public addEventLogs(Ljava/lang/String;)V
    .locals 4
    .param p1, "logs"    # Ljava/lang/String;

    .line 2952
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->date:Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Date;->setTime(J)V

    .line 2953
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->timeFormat:Ljava/text/SimpleDateFormat;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->date:Ljava/util/Date;

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 2955
    .local v0, "datetime":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2956
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    .line 2957
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->add(Ljava/lang/Object;)Z

    .line 2959
    :cond_0
    return-void
.end method

.method public addImCacheActionListener(Lcom/sec/internal/ims/im/IImCacheActionListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 174
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    return-void
.end method

.method public declared-synchronized addParticipant(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    monitor-enter p0

    .line 2448
    :try_start_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->registerParticipant(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2449
    monitor-exit p0

    return-void

    .line 2447
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized addToChatbotRoleUris(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    monitor-enter p0

    .line 2862
    if-eqz p1, :cond_1

    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    if-eqz v0, :cond_1

    .line 2863
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addToChatbotRoleUris: uri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    .line 2864
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2863
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2865
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z

    if-nez v0, :cond_0

    .line 2866
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->loadChatbotRoleUris()V

    .line 2868
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2861
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 2870
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 2
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 2683
    if-eqz p1, :cond_0

    .line 2684
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/MessageMap;->put(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 2686
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Message is null."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2688
    :goto_0
    return-void
.end method

.method public declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 426
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    monitor-exit p0

    return-void

    .line 425
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public closeDB()V
    .locals 1

    .line 2907
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister;->closeDB()V

    .line 2908
    return-void
.end method

.method public declared-synchronized cloudDeleteMessage(Ljava/lang/String;)I
    .locals 3
    .param p1, "msgId"    # Ljava/lang/String;

    monitor-enter p0

    .line 999
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cloud delete message: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1000
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1001
    .local v0, "id":I
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    .line 1002
    .local v1, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_1

    .line 1003
    instance-of v2, v1, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v2, :cond_0

    .line 1004
    move-object v2, v1

    check-cast v2, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImCache;->handleDeleteFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 1006
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->unregisterMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1008
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessage(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1009
    const/4 v2, 0x1

    monitor-exit p0

    return v2

    .line 998
    .end local v0    # "id":I
    .end local v1    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local p1    # "msgId":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public cloudDeleteParticipant(Ljava/lang/String;)I
    .locals 1
    .param p1, "id"    # Ljava/lang/String;

    .line 1061
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->cloudDeleteParticipant(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public cloudInsertMessage(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 989
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudInsertMessage(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public cloudInsertNotification(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1031
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudInsertNotification(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public cloudInsertParticipant(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 1
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1051
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudInsertParticipant(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public cloudUpdateMessage(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 1
    .param p1, "msgId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1020
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudUpdateMessage(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

.method public cloudUpdateParticipant(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 1
    .param p1, "rowId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1072
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudUpdateParticipant(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

.method public cloudUpdateSession(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 905
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudUpdateSession(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

.method public declared-synchronized cloudsearchAndInsertSession(Landroid/net/Uri;[Landroid/content/ContentValues;)I
    .locals 13
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # [Landroid/content/ContentValues;

    monitor-enter p0

    .line 1084
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cloudsearchAndInsertSession: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1090
    const/4 v0, 0x0

    if-eqz p2, :cond_9

    :try_start_1
    array-length v1, p2

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto/16 :goto_4

    .line 1094
    :cond_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1095
    .local v1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    array-length v3, p2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, p2, v4

    .line 1096
    .local v5, "value":Landroid/content/ContentValues;
    const-string/jumbo v6, "uri"

    .line 1097
    invoke-virtual {v5, v6}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1096
    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1095
    nop

    .end local v5    # "value":Landroid/content/ContentValues;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1099
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    aget-object v3, p2, v0

    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->cloudSessionTranslation(Landroid/content/ContentValues;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v3

    .line 1100
    .local v3, "chatDatacloud":Lcom/sec/internal/ims/im/ChatData;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v4

    .line 1101
    .local v4, "phoneId":I
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    if-eqz v5, :cond_8

    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1102
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v5

    const-string v6, "central_msg_store"

    invoke-interface {v5, v6}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 1104
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v5

    .line 1105
    .local v5, "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    sget-object v6, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "chatType = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Lcom/sec/internal/ims/im/ChatData$ChatType;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1106
    aget-object v6, p2, v0

    const-string v7, "conversation_id"

    invoke-virtual {v6, v7}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1108
    .local v6, "convId":Ljava/lang/String;
    const/4 v7, 0x0

    .line 1109
    .local v7, "chatData":Lcom/sec/internal/ims/im/ChatData;
    sget-object v8, Lcom/sec/internal/ims/im/ChatData$ChatType;->REGULAR_GROUP_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    if-ne v8, v5, :cond_2

    .line 1110
    sget-object v8, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v9, "open group chat, querySessionByConversationId."

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1111
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    const/4 v9, 0x0

    invoke-virtual {v8, v6, v9, v2}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByConversationId(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    .end local v7    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .local v2, "chatData":Lcom/sec/internal/ims/im/ChatData;
    goto :goto_1

    .line 1113
    .end local v2    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .restart local v7    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    .line 1114
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getPreferredUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getOwnIMSI()Ljava/lang/String;

    move-result-object v9

    .line 1113
    invoke-virtual {v2, v1, v5, v8, v9}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v2

    .line 1116
    .end local v7    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .restart local v2    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :goto_1
    if-eqz v2, :cond_4

    .line 1117
    if-eqz v6, :cond_3

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getConversationId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1118
    invoke-virtual {v2, v6}, Lcom/sec/internal/ims/im/ChatData;->setConversationId(Ljava/lang/String;)V

    .line 1119
    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v7, v2}, Lcom/sec/internal/ims/im/ImPersister;->onSessionUpdated(Lcom/sec/internal/ims/im/ChatData;)V

    .line 1121
    :cond_3
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ChatData;->getId()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return v0

    .line 1123
    :cond_4
    const/4 v7, 0x1

    .line 1124
    .local v7, "isSuccessfull":Z
    :try_start_2
    array-length v8, p2

    move v9, v0

    :goto_2
    if-ge v9, v8, :cond_6

    aget-object v10, p2, v9

    .line 1125
    .local v10, "value":Landroid/content/ContentValues;
    invoke-direct {p0, v10}, Lcom/sec/internal/ims/im/ImCache;->cloudParticipantTranslation(Landroid/content/ContentValues;)Lcom/sec/internal/ims/im/ImParticipant;

    move-result-object v11

    .line 1126
    .local v11, "participant":Lcom/sec/internal/ims/im/ImParticipant;
    iget-object v12, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/im/ImPersister;->insertParticipant(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1127
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImParticipant;->getId()I

    move-result v12

    if-gtz v12, :cond_5

    .line 1128
    const/4 v7, 0x0

    .line 1129
    goto :goto_3

    .line 1124
    .end local v10    # "value":Landroid/content/ContentValues;
    .end local v11    # "participant":Lcom/sec/internal/ims/im/ImParticipant;
    :cond_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 1132
    :cond_6
    :goto_3
    if-eqz v7, :cond_7

    .line 1133
    iget-object v8, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v8, v3}, Lcom/sec/internal/ims/im/ImPersister;->insertSession(Lcom/sec/internal/ims/im/ChatData;)V

    .line 1134
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ChatData;->getId()I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return v0

    .line 1136
    :cond_7
    monitor-exit p0

    return v0

    .line 1140
    .end local v2    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .end local v5    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local v6    # "convId":Ljava/lang/String;
    .end local v7    # "isSuccessfull":Z
    :cond_8
    monitor-exit p0

    return v0

    .line 1091
    .end local v1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v3    # "chatDatacloud":Lcom/sec/internal/ims/im/ChatData;
    .end local v4    # "phoneId":I
    :cond_9
    :goto_4
    :try_start_3
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "cloudsearchAndInsertSession: no values inserted"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1092
    monitor-exit p0

    return v0

    .line 1141
    :catch_0
    move-exception v1

    .line 1147
    .local v1, "e0":Ljava/lang/NullPointerException;
    :try_start_4
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "NullPointerException: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1148
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1149
    monitor-exit p0

    return v0

    .line 1083
    .end local v1    # "e0":Ljava/lang/NullPointerException;
    .end local p1    # "uri":Landroid/net/Uri;
    .end local p2    # "values":[Landroid/content/ContentValues;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public cloudupdateNotification(Ljava/lang/String;Landroid/content/ContentValues;)I
    .locals 1
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 1041
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->cloudUpdateNotification(Ljava/lang/String;Landroid/content/ContentValues;)I

    move-result v0

    return v0
.end method

.method public declared-synchronized deleteAllMessages(Ljava/lang/String;)V
    .locals 5
    .param p1, "chatId"    # Ljava/lang/String;

    monitor-enter p0

    .line 2615
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2616
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2617
    .local v0, "ftmsgs":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/FtMessage;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryAllMessageIdsByChatId(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    .line 2618
    .local v1, "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "deleteAllMessages ft message ids : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2619
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 2620
    .local v3, "id":I
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->getFtMessage(I)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v4

    .line 2621
    .local v4, "ftmsg":Lcom/sec/internal/ims/im/FtMessage;
    if-eqz v4, :cond_0

    .line 2622
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2624
    .end local v3    # "id":I
    .end local v4    # "ftmsg":Lcom/sec/internal/ims/im/FtMessage;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    goto :goto_0

    .line 2625
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    .line 2626
    .local v3, "msg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->handleDeleteFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 2627
    .end local v3    # "msg":Lcom/sec/internal/ims/im/FtMessage;
    goto :goto_1

    .line 2628
    :cond_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v2, p1}, Lcom/sec/internal/ims/im/MessageMap;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 2629
    .local v2, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-direct {p0, v2}, Lcom/sec/internal/ims/im/ImCache;->unregisterMessage(Ljava/util/List;)V

    .line 2632
    .end local v0    # "ftmsgs":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/FtMessage;>;"
    .end local v1    # "ids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v2    # "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_3
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessage(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2633
    monitor-exit p0

    return-void

    .line 2614
    .end local p1    # "chatId":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized deleteMessage(I)V
    .locals 2
    .param p1, "id"    # I

    monitor-enter p0

    .line 2599
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    .line 2600
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v0, :cond_1

    .line 2601
    instance-of v1, v0, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v1, :cond_0

    .line 2602
    move-object v1, v0

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->handleDeleteFtMessage(Lcom/sec/internal/ims/im/FtMessage;)V

    .line 2604
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->unregisterMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2606
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImPersister;->deleteMessage(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2607
    monitor-exit p0

    return-void

    .line 2598
    .end local v0    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local p1    # "id":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized deleteMessagesforCloudSyncUsingChatId(Ljava/util/List;Z)V
    .locals 8
    .param p2, "isLocalWipeout"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-enter p0

    .line 2570
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2571
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "central_msg_store"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    .line 2573
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteMessagesforCloudSyncUsingChatId: list "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2574
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2575
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2576
    .local v1, "cldGetInstance":Ljava/lang/reflect/Method;
    const/4 v3, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2577
    .local v3, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v3, :cond_0

    if-eqz p1, :cond_0

    .line 2578
    const-string v4, "deleteRCSMessageListUsingChatId"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/util/List;

    aput-object v7, v6, v5

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 2579
    .local v4, "method":Ljava/lang/reflect/Method;
    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {v4, v3, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2587
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :catch_0
    move-exception v0

    .line 2588
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 2585
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 2586
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 2589
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_0
    :goto_0
    goto :goto_1

    .line 2581
    :catch_2
    move-exception v0

    .line 2583
    .restart local v0    # "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 2584
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call cloud message service exception. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2589
    nop

    .line 2591
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 2569
    .end local p1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "isLocalWipeout":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized deleteMessagesforCloudSyncUsingMsgId(Ljava/util/List;Z)V
    .locals 8
    .param p2, "isLocalWipeout"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-enter p0

    .line 2539
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2540
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy()Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "central_msg_store"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    .line 2542
    :try_start_1
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteMessagesforCloudSyncUsingMsgId: list "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2543
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2544
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2545
    .local v1, "cldGetInstance":Ljava/lang/reflect/Method;
    const/4 v3, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2546
    .local v3, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v3, :cond_0

    if-eqz p1, :cond_0

    .line 2547
    const-string v4, "deleteRCSMessageListUsingMsgId"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/util/List;

    aput-object v7, v6, v5

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 2548
    .local v4, "method":Ljava/lang/reflect/Method;
    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    invoke-static {v4, v3, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2556
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :catch_0
    move-exception v0

    .line 2557
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 2554
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 2555
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 2558
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_0
    :goto_0
    goto :goto_1

    .line 2550
    :catch_2
    move-exception v0

    .line 2552
    .restart local v0    # "e":Ljava/lang/ReflectiveOperationException;
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 2553
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call cloud message service exception. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2558
    nop

    .line 2560
    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 2538
    .end local p1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p2    # "isLocalWipeout":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized deleteParticipant(Ljava/util/Collection;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    monitor-enter p0

    .line 2457
    :try_start_0
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->unregisterParticipant(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2458
    monitor-exit p0

    return-void

    .line 2456
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized deleteSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    monitor-enter p0

    .line 2475
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/MessageMap;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->unregisterMessage(Ljava/util/List;)V

    .line 2476
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->deleteParticipant(Ljava/util/Collection;)V

    .line 2477
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->unregisterSession(Lcom/sec/internal/ims/im/ImSession;)V

    .line 2478
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->removeActiveSession(Lcom/sec/internal/ims/im/ImSession;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2479
    monitor-exit p0

    return-void

    .line 2474
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public dump()V
    .locals 6

    .line 2914
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Dump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2915
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2916
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Event Logs:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2917
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2918
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mEventLogs:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2919
    .local v1, "event":Ljava/lang/String;
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2920
    .end local v1    # "event":Ljava/lang/String;
    goto :goto_0

    .line 2922
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2923
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Active Sessions:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2924
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 2925
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2927
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Pending messages:"

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2928
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2929
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sec/internal/ims/im/MessageMap;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 2930
    .local v3, "m":Lcom/sec/internal/ims/im/MessageBase;
    sget-object v4, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2931
    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_2

    .line 2932
    :cond_1
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2933
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    goto :goto_1

    .line 2934
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "All Sessions:"

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2937
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImPersister;->querySessions(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ChatData;

    .line 2938
    .local v1, "chat":Lcom/sec/internal/ims/im/ChatData;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->createSession(Lcom/sec/internal/ims/im/ChatData;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 2939
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->toStringForDump()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2940
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 2942
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x32

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/ImPersister;->queryMessagesByChatIdForDump(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2943
    .local v4, "message":Ljava/lang/String;
    sget-object v5, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v5, v4}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 2944
    .end local v4    # "message":Ljava/lang/String;
    goto :goto_4

    .line 2945
    :cond_3
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2946
    .end local v1    # "chat":Lcom/sec/internal/ims/im/ChatData;
    goto :goto_3

    .line 2948
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_4
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 2949
    return-void
.end method

.method public getActiveSessions()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation

    .line 2783
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized getAllImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Ljava/util/Set;
    .locals 5
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            ")",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter p0

    .line 732
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAllImSessionByParticipants chatType= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 732
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 734
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 736
    .local v0, "imSessions":Ljava/util/HashSet;, "Ljava/util/HashSet<Lcom/sec/internal/ims/im/ImSession;>;"
    const/4 v1, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 740
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->queryAllSessionByParticipant(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;)Ljava/util/List;

    move-result-object v2

    .line 742
    .local v2, "chatIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_3

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 747
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 748
    .local v3, "cid":Ljava/lang/String;
    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v4, v3}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/ImSession;

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 749
    nop

    .end local v3    # "cid":Ljava/lang/String;
    goto :goto_0

    .line 750
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_2
    monitor-exit p0

    return-object v0

    .line 743
    :cond_3
    :goto_1
    :try_start_1
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getImSessionByParticipants: Couldn\'t load from db."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 744
    monitor-exit p0

    return-object v1

    .line 737
    .end local v2    # "chatIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_4
    :goto_2
    monitor-exit p0

    return-object v1

    .line 731
    .end local v0    # "imSessions":Ljava/util/HashSet;, "Ljava/util/HashSet<Lcom/sec/internal/ims/im/ImSession;>;"
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getAllImSessions()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImSession;",
            ">;"
        }
    .end annotation

    .line 880
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public getAllPendingMessages(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;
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

    .line 1273
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/MessageMap;->getAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getFtMessage(I)Lcom/sec/internal/ims/im/FtMessage;
    .locals 2
    .param p1, "id"    # I

    .line 1315
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    .line 1316
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v1, v0, Lcom/sec/internal/ims/im/FtMessage;

    if-eqz v1, :cond_0

    .line 1317
    move-object v1, v0

    check-cast v1, Lcom/sec/internal/ims/im/FtMessage;

    return-object v1

    .line 1320
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public declared-synchronized getFtMessageforFtRequest(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/FtMessage;
    .locals 5
    .param p1, "chatid"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "fileSize"    # J
    .param p5, "fileTransferId"    # Ljava/lang/String;
    .param p6, "preferredUri"    # Lcom/sec/ims/util/ImsUri;

    monitor-enter p0

    .line 840
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFtMessageforFtRequest chatid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " fileName:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " fileSize:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " fileTransferId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " preferredUri: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    const-wide/16 v1, 0x0

    cmp-long v1, p3, v1

    if-lez v1, :cond_4

    if-nez p5, :cond_0

    goto :goto_0

    .line 851
    :cond_0
    const/4 v1, 0x0

    .line 852
    .local v1, "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v2, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 853
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v2, :cond_1

    .line 854
    invoke-virtual {v2, p2, p3, p4, p5}, Lcom/sec/internal/ims/im/ImSession;->findFtMessage(Ljava/lang/String;JLjava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v3

    move-object v1, v3

    .line 857
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    if-nez v1, :cond_3

    .line 858
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getFtMessageforFtRequest Couldn\'t find a FtMessage in ImSession."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 860
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v3, p5, p1}, Lcom/sec/internal/ims/im/ImPersister;->queryFtMessageByFileTransferId(Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;

    move-result-object v3

    move-object v1, v3

    .line 861
    if-eqz v1, :cond_2

    .line 862
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMessage;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 864
    :cond_2
    :try_start_1
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v4, "getFtMessageforFtRequest Couldn\'t find a FtMessage by fileTransferId in db."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 867
    monitor-exit p0

    return-object v0

    .line 871
    :cond_3
    monitor-exit p0

    return-object v1

    .line 848
    .end local v1    # "ftMsg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_4
    :goto_0
    monitor-exit p0

    return-object v0

    .line 839
    .end local p1    # "chatid":Ljava/lang/String;
    .end local p2    # "fileName":Ljava/lang/String;
    .end local p3    # "fileSize":J
    .end local p5    # "fileTransferId":Ljava/lang/String;
    .end local p6    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getFtMsrpMessage(Ljava/lang/Object;)Lcom/sec/internal/ims/im/FtMsrpMessage;
    .locals 5
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 1330
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 1331
    return-object v0

    .line 1333
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageMap;->getAll()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 1334
    .local v2, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v3, :cond_1

    .line 1335
    move-object v3, v2

    check-cast v3, Lcom/sec/internal/ims/im/FtMsrpMessage;

    .line 1336
    .local v3, "ftMsrpMessage":Lcom/sec/internal/ims/im/FtMsrpMessage;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMsrpMessage;->getRawHandle()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1337
    return-object v3

    .line 1340
    .end local v2    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local v3    # "ftMsrpMessage":Lcom/sec/internal/ims/im/FtMsrpMessage;
    :cond_1
    goto :goto_0

    .line 1341
    :cond_2
    return-object v0
.end method

.method public getImMessage(I)Lcom/sec/internal/ims/im/ImMessage;
    .locals 2
    .param p1, "id"    # I

    .line 1283
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->getMessage(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    .line 1284
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v1, v0, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v1, :cond_0

    .line 1285
    move-object v1, v0

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    return-object v1

    .line 1288
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getImMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 2
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "cid"    # Ljava/lang/String;
    .param p4, "ownImsi"    # Ljava/lang/String;

    .line 1300
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImCache;->getMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    .line 1301
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v1, v0, Lcom/sec/internal/ims/im/ImMessage;

    if-eqz v1, :cond_0

    .line 1302
    move-object v1, v0

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    return-object v1

    .line 1305
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 1
    .param p1, "chatId"    # Ljava/lang/String;

    .line 569
    if-nez p1, :cond_0

    .line 570
    const/4 v0, 0x0

    return-object v0

    .line 572
    :cond_0
    monitor-enter p0

    .line 573
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;

    monitor-exit p0

    return-object v0

    .line 574
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public declared-synchronized getImSessionByContributionId(Ljava/lang/String;Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ImSession;
    .locals 4
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "cid"    # Ljava/lang/String;
    .param p3, "isGroupChat"    # Z

    monitor-enter p0

    .line 578
    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 579
    monitor-exit p0

    return-object v0

    .line 582
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 583
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 584
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, p3, :cond_1

    .line 585
    monitor-exit p0

    return-object v2

    .line 587
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 589
    :cond_2
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByContributionId(Ljava/lang/String;Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    .line 590
    .local v1, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-nez v1, :cond_3

    .line 591
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getImSessionByContributionId: Couldn\'t load from db."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 592
    monitor-exit p0

    return-object v0

    .line 595
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 577
    .end local v1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "cid":Ljava/lang/String;
    .end local p3    # "isGroupChat":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getImSessionByContributionId(Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ImSession;
    .locals 4
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "isGroupChat"    # Z

    monitor-enter p0

    .line 608
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 609
    monitor-exit p0

    return-object v0

    .line 612
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 613
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v3, p2, :cond_1

    .line 614
    monitor-exit p0

    return-object v2

    .line 616
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 618
    :cond_2
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByContributionId(Ljava/lang/String;Z)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    .line 619
    .local v1, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-nez v1, :cond_3

    .line 620
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getImSessionByContributionId: Couldn\'t load from db."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 621
    monitor-exit p0

    return-object v0

    .line 624
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 607
    .end local v1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .end local p1    # "cid":Ljava/lang/String;
    .end local p2    # "isGroupChat":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getImSessionByConversationId(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/ImSession;
    .locals 4
    .param p1, "cid"    # Ljava/lang/String;
    .param p2, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "isGroupChat"    # Z

    monitor-enter p0

    .line 639
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getImSessionByConversationId cid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " preferredUri="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " isGroupChat="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 641
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 642
    monitor-exit p0

    return-object v0

    .line 645
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 646
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-direct {p0, p1, p2, v2}, Lcom/sec/internal/ims/im/ImCache;->matchConversationIdAndPreferredUri(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 647
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, p3, :cond_1

    .line 648
    monitor-exit p0

    return-object v2

    .line 650
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 652
    :cond_2
    :try_start_2
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    .line 653
    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByConversationId(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Z)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    .line 655
    .local v1, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-nez v1, :cond_3

    .line 656
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getImSessionByConversationId: Couldn\'t load from db."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 657
    monitor-exit p0

    return-object v0

    .line 660
    :cond_3
    :try_start_3
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    .line 638
    .end local v1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    .end local p1    # "cid":Ljava/lang/String;
    .end local p2    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    .end local p3    # "isGroupChat":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession;
    .locals 4
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter p0

    .line 765
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getImSessionByParticipants chatType= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 766
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " preferredLine="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 767
    invoke-static {p3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 765
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 768
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 772
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 773
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v3

    if-ne v3, p2, :cond_1

    .line 774
    invoke-direct {p0, p1, p3, v2}, Lcom/sec/internal/ims/im/ImCache;->matchParticipantsAndPreferredUri(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 775
    monitor-exit p0

    return-object v2

    .line 777
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 779
    :cond_2
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1, p1, p2, p3}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    .line 781
    .local v1, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-nez v1, :cond_3

    .line 782
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getImSessionByParticipants: Couldn\'t load from db."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 783
    monitor-exit p0

    return-object v0

    .line 786
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 769
    .end local v1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :cond_4
    :goto_1
    monitor-exit p0

    return-object v0

    .line 764
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p3    # "preferredLine":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 6
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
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
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    monitor-enter p0

    .line 694
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getImSessionByParticipants chatType= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " participants="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 695
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " preferredLine="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 696
    invoke-static {p3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " imsi="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    invoke-static {p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 694
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 703
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 704
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "chat Type "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " imsi="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatType()Lcom/sec/internal/ims/im/ChatData$ChatType;

    move-result-object v3

    if-ne v3, p2, :cond_1

    .line 706
    invoke-direct {p0, p1, p3, v2}, Lcom/sec/internal/ims/im/ImCache;->matchParticipantsAndPreferredUri(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/ImSession;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 707
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 708
    monitor-exit p0

    return-object v2

    .line 710
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 712
    :cond_2
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/im/ChatData;

    move-result-object v1

    .line 714
    .local v1, "chatData":Lcom/sec/internal/ims/im/ChatData;
    if-nez v1, :cond_3

    .line 715
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getImSessionByParticipants: Couldn\'t load from db."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 716
    monitor-exit p0

    return-object v0

    .line 719
    :cond_3
    :try_start_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ChatData;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 700
    .end local v1    # "chatData":Lcom/sec/internal/ims/im/ChatData;
    :cond_4
    :goto_1
    monitor-exit p0

    return-object v0

    .line 693
    .end local p1    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p2    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p3    # "preferredLine":Lcom/sec/ims/util/ImsUri;
    .end local p4    # "imsi":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 1
    .param p2, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p3, "imsi"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .line 679
    .local p1, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    return-object v0
.end method

.method public getImSessionByRawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession;
    .locals 3
    .param p1, "rawHandle"    # Ljava/lang/Object;

    .line 670
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 671
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImSession;->hasImSessionInfo(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 672
    return-object v1

    .line 674
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 675
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public declared-synchronized getMessage(I)Lcom/sec/internal/ims/im/MessageBase;
    .locals 3
    .param p1, "id"    # I

    monitor-enter p0

    .line 1210
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1211
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v0, :cond_0

    .line 1212
    monitor-exit p0

    return-object v0

    .line 1215
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1

    move-object v0, v1

    .line 1216
    if-eqz v0, :cond_1

    .line 1217
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v1

    .line 1220
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    const/4 v1, 0x0

    monitor-exit p0

    return-object v1

    .line 1209
    .end local v0    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local p1    # "id":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    monitor-enter p0

    .line 1404
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1406
    monitor-exit p0

    return-object v1

    .line 1408
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/MessageMap;->get(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1409
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v0, :cond_1

    .line 1410
    monitor-exit p0

    return-object v0

    .line 1412
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->queryMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v2

    move-object v0, v2

    .line 1413
    if-eqz v0, :cond_2

    .line 1414
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v1

    .line 1416
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_2
    monitor-exit p0

    return-object v1

    .line 1403
    .end local v0    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local p1    # "imdnId":Ljava/lang/String;
    .end local p2    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 3
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "cid"    # Ljava/lang/String;
    .param p4, "ownImsi"    # Ljava/lang/String;

    monitor-enter p0

    .line 1380
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1382
    monitor-exit p0

    return-object v1

    .line 1384
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/im/MessageMap;->get(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1385
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v0, :cond_1

    .line 1386
    monitor-exit p0

    return-object v0

    .line 1388
    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v2

    move-object v0, v2

    .line 1389
    if-eqz v0, :cond_2

    .line 1390
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v1

    .line 1392
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_2
    monitor-exit p0

    return-object v1

    .line 1379
    .end local v0    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local p1    # "imdnId":Ljava/lang/String;
    .end local p2    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local p3    # "cid":Ljava/lang/String;
    .end local p4    # "ownImsi":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;
    .locals 5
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
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1458
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIdsForDisplayAggregation(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/Long;)Ljava/util/List;

    move-result-object v0

    .line 1460
    .local v0, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1461
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 1462
    .local v3, "id":I
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1463
    .end local v3    # "id":I
    goto :goto_0

    .line 1464
    :cond_0
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMessageIdsForDisplayAggregation: list="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1465
    return-object v1
.end method

.method public declared-synchronized getMessages(Ljava/util/Collection;)Ljava/util/List;
    .locals 8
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

    .local p1, "ids":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    monitor-enter p0

    .line 1230
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1231
    .local v0, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1232
    .local v1, "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1233
    .local v3, "idstr":Ljava/lang/String;
    const/4 v4, 0x0

    .line 1235
    .local v4, "msg":Lcom/sec/internal/ims/im/MessageBase;
    :try_start_1
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v4, v5

    .line 1240
    nop

    .line 1241
    if-eqz v4, :cond_0

    .line 1242
    :try_start_2
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1244
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1246
    .end local v3    # "idstr":Ljava/lang/String;
    .end local v4    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :goto_1
    goto :goto_0

    .line 1236
    .restart local v3    # "idstr":Ljava/lang/String;
    .restart local v4    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :catch_0
    move-exception v5

    .line 1237
    .local v5, "e":Ljava/lang/NumberFormatException;
    sget-object v6, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Number format exception while parsing id"

    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1238
    invoke-virtual {v5}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 1239
    goto :goto_0

    .line 1247
    .end local v3    # "idstr":Ljava/lang/String;
    .end local v4    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .end local v5    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 1248
    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    .line 1249
    .local v3, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    .line 1250
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1251
    nop

    .end local v3    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_2

    .line 1253
    :cond_2
    monitor-exit p0

    return-object v0

    .line 1229
    .end local v0    # "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    .end local v1    # "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p1    # "ids":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getMessagesForPendingNotificationByChatId(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .param p1, "chatId"    # Ljava/lang/String;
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

    monitor-enter p0

    .line 1351
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageIdsForPendingNotification(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 1352
    .local v0, "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "pending notifications count:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1355
    .local v1, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1356
    .local v2, "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1357
    .local v4, "id":I
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/MessageMap;->containsKey(I)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1358
    iget-object v5, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1360
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1362
    .end local v4    # "id":I
    :goto_1
    goto :goto_0

    .line 1363
    :cond_1
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    .line 1364
    .local v4, "m":Lcom/sec/internal/ims/im/MessageBase;
    invoke-direct {p0, v4}, Lcom/sec/internal/ims/im/ImCache;->loadExtras(Lcom/sec/internal/ims/im/MessageBase;)Lcom/sec/internal/ims/im/MessageBase;

    .line 1365
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1366
    nop

    .end local v4    # "m":Lcom/sec/internal/ims/im/MessageBase;
    goto :goto_2

    .line 1367
    :cond_2
    monitor-exit p0

    return-object v1

    .line 1350
    .end local v0    # "messageIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    .end local v1    # "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    .end local v2    # "messageIdsForQuerying":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p1    # "chatId":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public getNotificationStatus(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/NotificationStatus;
    .locals 1
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;

    .line 1490
    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 1493
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->queryNotificationStatus(Ljava/lang/String;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/NotificationStatus;

    move-result-object v0

    return-object v0

    .line 1491
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getParticipants(Ljava/lang/String;)Ljava/util/Set;
    .locals 2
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

    .line 1475
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    .line 1476
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v0, :cond_0

    .line 1477
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v1

    return-object v1

    .line 1479
    :cond_0
    const/4 v1, 0x0

    return-object v1
.end method

.method public getPendingMessage(I)Lcom/sec/internal/ims/im/MessageBase;
    .locals 1
    .param p1, "id"    # I

    .line 1263
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    return-object v0
.end method

.method public hasFileTransferInprogress()Z
    .locals 5

    .line 2806
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageMap;->getAll()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2807
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    .line 2808
    .local v2, "msg":Lcom/sec/internal/ims/im/MessageBase;
    instance-of v3, v2, Lcom/sec/internal/ims/im/FtMsrpMessage;

    if-eqz v3, :cond_0

    .line 2809
    move-object v3, v2

    check-cast v3, Lcom/sec/internal/ims/im/FtMessage;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtMessage;->getStateId()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 2810
    const/4 v1, 0x1

    return v1

    .line 2813
    .end local v2    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    :cond_0
    goto :goto_0

    .line 2814
    :cond_1
    const/4 v1, 0x0

    return v1
.end method

.method public hasProcessingFileTransfer()Z
    .locals 3

    .line 2823
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 2824
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    iget-object v2, v1, Lcom/sec/internal/ims/im/ImSession;->mProcessingFileTransfer:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v1, Lcom/sec/internal/ims/im/ImSession;->mPendingFileTransfer:Ljava/util/ArrayList;

    .line 2825
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 2828
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 2826
    .restart local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_1
    :goto_1
    const/4 v0, 0x1

    return v0

    .line 2829
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public initializeLruCache(I)V
    .locals 2
    .param p1, "maxConcurrentSession"    # I

    .line 160
    if-gtz p1, :cond_0

    .line 161
    const/16 p1, 0x64

    .line 164
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    const/16 v1, 0x1f4

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->resize(I)V

    .line 165
    return-void
.end method

.method public declared-synchronized isChatbotRoleUri(Lcom/sec/ims/util/ImsUri;)Z
    .locals 1
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    monitor-enter p0

    .line 2884
    if-eqz p1, :cond_1

    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    if-eqz v0, :cond_1

    .line 2885
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z

    if-nez v0, :cond_0

    .line 2886
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->loadChatbotRoleUris()V

    .line 2888
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 2883
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 2890
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    const/4 v0, 0x0

    monitor-exit p0

    return v0
.end method

.method public isEstablishedSessionExist()Z
    .locals 3

    .line 2792
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 2793
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->isEstablishedState()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2794
    const/4 v0, 0x1

    return v0

    .line 2796
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 2797
    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized isLoaded()Z
    .locals 1

    monitor-enter p0

    .line 419
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public synthetic lambda$new$0$ImCache(Ljava/util/Observable;Ljava/lang/Object;)V
    .locals 3
    .param p1, "observable"    # Ljava/util/Observable;
    .param p2, "data"    # Ljava/lang/Object;

    .line 206
    instance-of v0, p1, Lcom/sec/internal/ims/im/ChatData;

    if-eqz v0, :cond_0

    .line 207
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/im/ChatData;

    move-object v1, p2

    check-cast v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImCache;->updateChat(Lcom/sec/internal/ims/im/ChatData;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    goto :goto_0

    .line 208
    :cond_0
    instance-of v0, p1, Lcom/sec/internal/ims/im/MessageBase;

    if-eqz v0, :cond_1

    .line 209
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/im/MessageBase;

    move-object v1, p2

    check-cast v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImCache;->updateMessage(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    goto :goto_0

    .line 210
    :cond_1
    instance-of v0, p1, Lcom/sec/internal/ims/im/ImParticipant;

    if-eqz v0, :cond_2

    .line 211
    move-object v0, p1

    check-cast v0, Lcom/sec/internal/ims/im/ImParticipant;

    move-object v1, p2

    check-cast v1, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, v0, v1}, Lcom/sec/internal/ims/im/ImCache;->updateParticipant(Lcom/sec/internal/ims/im/ImParticipant;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V

    goto :goto_0

    .line 213
    :cond_2
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown observable :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", data : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    :goto_0
    return-void
.end method

.method public declared-synchronized load(Lcom/sec/internal/ims/im/ImModule;)V
    .locals 3
    .param p1, "imModule"    # Lcom/sec/internal/ims/im/ImModule;

    monitor-enter p0

    .line 285
    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    if-eqz v0, :cond_0

    .line 286
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Alraedy loaded"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    monitor-exit p0

    return-void

    .line 290
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    :try_start_1
    iput-object p1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 291
    new-instance v0, Lcom/sec/internal/ims/im/ImPersister;

    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v0, v1, v2}, Lcom/sec/internal/ims/im/ImPersister;-><init>(Landroid/content/Context;Lcom/sec/internal/ims/im/ImModule;)V

    iput-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    .line 292
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 293
    monitor-exit p0

    return-void

    .line 284
    .end local p1    # "imModule":Lcom/sec/internal/ims/im/ImModule;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized loadImSessionByChatType(Z)V
    .locals 6
    .param p1, "isGroupChat"    # Z

    monitor-enter p0

    .line 299
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadImSessionByChatType"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->querySessionByChatType(Z)Ljava/util/List;

    move-result-object v0

    .line 302
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 303
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "No session"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 305
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 306
    .local v2, "chatId":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "loaded chat id : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 308
    nop

    .end local v2    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 310
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 298
    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local p1    # "isGroupChat":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized loadImSessionForAutoRejoin()V
    .locals 6

    monitor-enter p0

    .line 316
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadImSessionForAutoRejoin"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister;->querySessionForAutoRejoin()Ljava/util/List;

    move-result-object v0

    .line 319
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 320
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "No AutoRejoin session"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 322
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 323
    .local v2, "chatId":Ljava/lang/String;
    sget-object v3, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Autorejoin chat id : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 325
    nop

    .end local v2    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 327
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 315
    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized loadImSessionWithFailedFTMessages()V
    .locals 4

    monitor-enter p0

    .line 376
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadImSessionWithFailedFTMessages"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 377
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister;->queryAllChatIDwithFailedFTMessages()Ljava/util/List;

    move-result-object v0

    .line 378
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 379
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "No failed ft messages in any sessions"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 381
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " failed message(s)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 383
    .local v2, "chatId":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 384
    nop

    .end local v2    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 386
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 375
    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized loadImSessionWithPendingMessages()V
    .locals 4

    monitor-enter p0

    .line 337
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v1, "loadImSessionWithPendingMessages"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImPersister;->queryAllChatIDwithPendingMessages()Ljava/util/List;

    move-result-object v0

    .line 339
    .local v0, "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 340
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v2, "No pending messages in any sessions"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 342
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pending message(s)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 343
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 344
    .local v2, "chatId":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 345
    nop

    .end local v2    # "chatId":Ljava/lang/String;
    goto :goto_0

    .line 347
    :cond_1
    :goto_1
    monitor-exit p0

    return-void

    .line 336
    .end local v0    # "ret":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized loadLastSentMessages(Ljava/util/List;)Ljava/util/List;
    .locals 1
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

    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-enter p0

    .line 409
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->queryLastSentMessages(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized makeNewEmptySession(Ljava/lang/String;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession;
    .locals 17
    .param p1, "ownImsi"    # Ljava/lang/String;
    .param p3, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p4, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p5, "preferredUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    monitor-enter p0

    .line 1668
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "makeNewEmptySession: chatType="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " participants="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1669
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " prefUri="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1670
    invoke-static/range {p5 .. p5}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ownImsi= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1671
    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1668
    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1673
    const/4 v0, 0x0

    .line 1676
    .local v0, "conversationId":Ljava/lang/String;
    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v6

    .line 1678
    .local v6, "phoneId":I
    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->CPM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v7, v8, :cond_1

    .line 1679
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 1680
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1681
    move-object v7, v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v7

    :goto_0
    move-object v8, v0

    .local v7, "contributionId":Ljava/lang/String;
    goto :goto_1

    .line 1683
    .end local v7    # "contributionId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v7

    move-object v8, v0

    .line 1686
    .end local v0    # "conversationId":Ljava/lang/String;
    .restart local v7    # "contributionId":Ljava/lang/String;
    .local v8, "conversationId":Ljava/lang/String;
    :goto_1
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    move-object v9, v0

    .line 1687
    .local v9, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1688
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1689
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1690
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1691
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1692
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1694
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v10

    .line 1693
    invoke-static {v3, v5, v2, v10}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1695
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1696
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1697
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->preferredLineUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1698
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1699
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getOwnPhoneNum(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownPhoneNum(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1700
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1701
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1702
    move-object/from16 v10, p4

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1703
    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1704
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    move-object v11, v0

    .line 1706
    .local v11, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-direct {v1, v11}, Lcom/sec/internal/ims/im/ImCache;->registerSession(Lcom/sec/internal/ims/im/ImSession;)V

    .line 1707
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerParticipant(Ljava/util/Collection;)V

    .line 1709
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1710
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v12, "central_msg_store"

    invoke-interface {v0, v12}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    .line 1712
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1713
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v12, "getInstance"

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    const/16 v16, 0x0

    aput-object v15, v14, v16

    invoke-virtual {v0, v12, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 1714
    .local v12, "cldGetInstance":Ljava/lang/reflect/Method;
    const/4 v14, 0x0

    new-array v15, v13, [Ljava/lang/Object;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v13

    aput-object v13, v15, v16

    invoke-virtual {v12, v14, v15}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 1715
    .local v13, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v13, :cond_2

    .line 1716
    const-string v14, "createSession"

    const/4 v15, 0x1

    new-array v2, v15, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v2, v16

    invoke-virtual {v0, v14, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1717
    .local v2, "createSessionMethod":Ljava/lang/reflect/Method;
    const-string v14, "createParticipant"

    const/4 v15, 0x1

    new-array v3, v15, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v3, v16

    invoke-virtual {v0, v14, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1718
    .local v3, "createParticipantMethod":Ljava/lang/reflect/Method;
    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/Object;

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v14

    aput-object v14, v15, v16

    invoke-static {v2, v13, v15}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1719
    const/4 v14, 0x1

    new-array v14, v14, [Ljava/lang/Object;

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v15

    aput-object v15, v14, v16

    invoke-static {v3, v13, v14}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1727
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "createSessionMethod":Ljava/lang/reflect/Method;
    .end local v3    # "createParticipantMethod":Ljava/lang/reflect/Method;
    .end local v12    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v13    # "cldMsgServiceObj":Ljava/lang/Object;
    :cond_2
    goto :goto_2

    .line 1725
    :catch_0
    move-exception v0

    .line 1726
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_2

    .line 1721
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1723
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 1724
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "call cloud message service exception. "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1727
    nop

    .line 1729
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_3
    :goto_2
    monitor-exit p0

    return-object v11

    .line 1667
    .end local v6    # "phoneId":I
    .end local v7    # "contributionId":Ljava/lang/String;
    .end local v8    # "conversationId":Ljava/lang/String;
    .end local v9    # "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    .end local v11    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p1    # "ownImsi":Ljava/lang/String;
    .end local p2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p3    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p4    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local p5    # "preferredUri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewIncomingFtHttpMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Landroid/net/Network;Ljava/lang/String;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    .locals 6
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p4, "network"    # Landroid/net/Network;
    .param p5, "suggestion"    # Ljava/lang/String;

    monitor-enter p0

    .line 2284
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    .line 2285
    .local v0, "phoneId":I
    iget-object v1, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractImDirection(ILcom/sec/internal/ims/im/ImCpimNamespaces;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    .line 2286
    .local v1, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v2, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v2}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractMaapTrafficType(Lcom/sec/internal/ims/im/ImCpimNamespaces;)Ljava/lang/String;

    move-result-object v2

    .line 2288
    .local v2, "maapTrafficType":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->builder()Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2289
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2290
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2291
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2292
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2293
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2294
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2295
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2296
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 2297
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v5, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 2298
    invoke-virtual {v4, v0, v5}, Lcom/sec/internal/ims/im/ImModule;->normalizeUri(ILcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 2299
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 2300
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 2301
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2302
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 2303
    invoke-static {v4}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 2304
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2305
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 2306
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2307
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2309
    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    if-eqz v4, :cond_0

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    goto :goto_0

    .line 2310
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2308
    :goto_0
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    const/4 v4, 0x0

    .line 2311
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 2312
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 2313
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-boolean v4, p3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mExtraFt:Z

    .line 2314
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2315
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2316
    invoke-virtual {v3, p4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2317
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2318
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2319
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2320
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2321
    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2322
    invoke-virtual {v3, p5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->suggestion(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2323
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2324
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->isGroupChat(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2325
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->build()Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    move-result-object v3

    .line 2327
    .local v3, "msg":Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2328
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2329
    monitor-exit p0

    return-object v3

    .line 2283
    .end local v0    # "phoneId":I
    .end local v1    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local v2    # "maapTrafficType":Ljava/lang/String;
    .end local v3    # "msg":Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .end local p4    # "network":Landroid/net/Network;
    .end local p5    # "suggestion":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized makeNewIncomingFtHttpMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;Landroid/net/Network;)Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    .locals 6
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "event"    # Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    .param p4, "network"    # Landroid/net/Network;

    monitor-enter p0

    .line 2342
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    .line 2343
    .local v0, "phoneId":I
    iget-object v1, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractImDirection(ILcom/sec/internal/ims/im/ImCpimNamespaces;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v1

    .line 2344
    .local v1, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v2, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v2}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractMaapTrafficType(Lcom/sec/internal/ims/im/ImCpimNamespaces;)Ljava/lang/String;

    move-result-object v2

    .line 2346
    .local v2, "maapTrafficType":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage;->builder()Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    move-result-object v3

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2347
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2348
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2349
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2350
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2351
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2352
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2353
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2354
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 2355
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v5, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 2356
    invoke-virtual {v4, v0, v5}, Lcom/sec/internal/ims/im/ImModule;->normalizeUri(ILcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 2357
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 2358
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 2359
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2360
    invoke-virtual {v3, v1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 2361
    invoke-static {v4}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    const/4 v4, 0x1

    .line 2362
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 2363
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2364
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 2365
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2366
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2368
    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    if-eqz v4, :cond_0

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v4}, Ljava/util/Date;->getTime()J

    move-result-wide v4

    goto :goto_0

    .line 2369
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 2367
    :goto_0
    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    const/4 v4, 0x0

    .line 2370
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 2371
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 2372
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-boolean v4, p3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mExtraFt:Z

    .line 2373
    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    iget-object v4, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2374
    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2375
    invoke-virtual {v3, p4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2376
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2377
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2378
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2379
    invoke-virtual {v3, p1}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2380
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2381
    invoke-virtual {v3, v2}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;

    .line 2382
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/FtHttpIncomingMessage$Builder;->build()Lcom/sec/internal/ims/im/FtHttpIncomingMessage;

    move-result-object v3

    .line 2384
    .local v3, "msg":Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    invoke-direct {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2385
    invoke-virtual {p0, v3}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2386
    monitor-exit p0

    return-object v3

    .line 2341
    .end local v0    # "phoneId":I
    .end local v1    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local v2    # "maapTrafficType":Ljava/lang/String;
    .end local v3    # "msg":Lcom/sec/internal/ims/im/FtHttpIncomingMessage;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "event":Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    .end local p4    # "network":Landroid/net/Network;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized makeNewIncomingFtMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;Z)Lcom/sec/internal/ims/im/FtMessage;
    .locals 9
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "event"    # Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .param p4, "isSlmSvcMsg"    # Z

    monitor-enter p0

    .line 2040
    :try_start_0
    iget-object v0, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v0

    .line 2042
    .local v0, "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    iget-boolean v1, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsPublicAccountMsg:Z

    if-eqz v1, :cond_0

    .line 2043
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    move-object v0, v1

    .line 2045
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v1

    .line 2046
    .local v1, "phoneId":I
    iget-object v2, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractImDirection(ILcom/sec/internal/ims/im/ImCpimNamespaces;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    .line 2047
    .local v2, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v3, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v3}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractMaapTrafficType(Lcom/sec/internal/ims/im/ImCpimNamespaces;)Ljava/lang/String;

    move-result-object v3

    .line 2049
    .local v3, "maapTrafficType":Ljava/lang/String;
    sget-object v4, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "makeNewIncomingFtMessage msgType: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2051
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 2052
    .local v4, "messagingTech":Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    iget-boolean v5, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsSlmSvcMsg:Z

    if-eqz v5, :cond_2

    .line 2053
    iget-boolean v5, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsLMM:Z

    if-eqz v5, :cond_1

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    goto :goto_0

    :cond_1
    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    :goto_0
    move-object v4, v5

    .line 2057
    :cond_2
    invoke-static {}, Lcom/sec/internal/ims/im/FtMsrpMessage;->builder()Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    move-result-object v5

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2058
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2059
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2060
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2061
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2062
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2063
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2064
    invoke-virtual {v6, v1}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2065
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2066
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2067
    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    if-eqz v6, :cond_3

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFilePath:Ljava/lang/String;

    goto :goto_1

    :cond_3
    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileName:Ljava/lang/String;

    :goto_1
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->filePath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileName:Ljava/lang/String;

    .line 2068
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileName(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-wide v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileSize:J

    .line 2069
    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileSize(J)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mThumbPath:Ljava/lang/String;

    .line 2070
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->thumbnailPath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2071
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImModule;->getThumbnailTool()Lcom/sec/internal/ims/util/ThumbnailTool;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->thumbnailTool(Lcom/sec/internal/ims/util/ThumbnailTool;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mTimeDuration:I

    .line 2072
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->timeDuration(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mSenderUri:Lcom/sec/ims/util/ImsUri;

    .line 2073
    invoke-virtual {v6, v1, v7}, Lcom/sec/internal/ims/im/ImModule;->normalizeUri(ILcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mUserAlias:Ljava/lang/String;

    .line 2074
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    .line 2075
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->rawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    move-result-object v5

    .line 2076
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isGroupChat(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    sget-object v6, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2077
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2078
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2079
    invoke-virtual {v5, p4}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContentType:Ljava/lang/String;

    .line 2080
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2081
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2082
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    .line 2083
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mInReplyToConversationId:Ljava/lang/String;

    .line 2084
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->inReplyToConversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnId:Ljava/lang/String;

    .line 2085
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 2086
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDisposition:Ljava/util/Set;

    .line 2087
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mFileTransferId:Ljava/lang/String;

    .line 2088
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileTransferId(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2089
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2091
    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;

    if-eqz v7, :cond_4

    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v7}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    goto :goto_2

    .line 2092
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 2090
    :goto_2
    invoke-virtual {v5, v7, v8}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRecRouteList:Ljava/util/List;

    .line 2093
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2094
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mDeviceName:Ljava/lang/String;

    .line 2095
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->deviceName(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mReliableMessage:Ljava/lang/String;

    .line 2096
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-boolean v7, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mExtraFt:Z

    .line 2097
    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v7, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2098
    invoke-virtual {v7, v1}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2099
    sget-object v7, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v2, v7, :cond_5

    .line 2100
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v6

    goto :goto_3

    :cond_5
    nop

    .line 2099
    :goto_3
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-boolean v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mIsRoutingMsg:Z

    .line 2101
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isRoutingMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v6, p3, Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 2102
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->routingType(Lcom/sec/internal/ims/im/MessageBase$RoutingType;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2103
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->getDeviceId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2104
    invoke-virtual {v5, p1}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2105
    invoke-virtual {v5, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2106
    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2107
    invoke-virtual {v5}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->build()Lcom/sec/internal/ims/im/FtMsrpMessage;

    move-result-object v5

    .line 2109
    .local v5, "msg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-direct {p0, v5}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2110
    invoke-virtual {p0, v5}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2111
    monitor-exit p0

    return-object v5

    .line 2039
    .end local v0    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local v1    # "phoneId":I
    .end local v2    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local v3    # "maapTrafficType":Ljava/lang/String;
    .end local v4    # "messagingTech":Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .end local v5    # "msg":Lcom/sec/internal/ims/im/FtMessage;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "event":Lcom/sec/internal/ims/im/event/FtIncomingSessionEvent;
    .end local p4    # "isSlmSvcMsg":Z
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized makeNewIncomingMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;Landroid/net/Network;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 20
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .param p4, "network"    # Landroid/net/Network;
    .param p5, "suggestion"    # Ljava/lang/String;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    monitor-enter p0

    .line 1823
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    move v4, v0

    .line 1824
    .local v4, "phoneId":I
    iget-object v0, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v4, v0}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractImDirection(ILcom/sec/internal/ims/im/ImCpimNamespaces;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    move-object v5, v0

    .line 1825
    .local v5, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v0, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractMaapTrafficType(Lcom/sec/internal/ims/im/ImCpimNamespaces;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    .line 1827
    .local v6, "maapTrafficType":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1828
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1829
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1830
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1831
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1832
    invoke-virtual {v7, v4}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1833
    invoke-virtual {v7, v4}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1834
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v7, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 1835
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1836
    move-object/from16 v7, p5

    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->suggestion(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v9, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 1837
    invoke-virtual {v8, v4, v9}, Lcom/sec/internal/ims/im/ImModule;->normalizeUri(ILcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 1838
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 1839
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 1840
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1841
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 1842
    invoke-static {v8}, Lcom/sec/internal/ims/im/MessageBase;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 1843
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v8, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1844
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 1845
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1846
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v0, v8, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1848
    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    if-eqz v8, :cond_0

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    goto :goto_0

    .line 1849
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 1847
    :goto_0
    invoke-virtual {v0, v8, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 1850
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1851
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDeviceName:Ljava/lang/String;

    .line 1852
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deviceName(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 1853
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-boolean v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mExtraFt:Z

    .line 1854
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1855
    invoke-virtual {v8, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1856
    sget-object v8, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v9, 0x0

    if-ne v5, v8, :cond_1

    .line 1857
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v8

    goto :goto_1

    :cond_1
    move v8, v9

    .line 1856
    :goto_1
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-boolean v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mIsRoutingMsg:Z

    .line 1858
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isRoutingMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v8, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1859
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->routingType(Lcom/sec/internal/ims/im/MessageBase$RoutingType;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1860
    move-object/from16 v8, p4

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1861
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1862
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getContributionId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;->mDeviceId:Ljava/lang/String;

    .line 1863
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deviceId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1864
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1865
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1866
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0

    move-object v10, v0

    .line 1868
    .local v10, "msg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-direct {v1, v10}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1869
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1870
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v11, "central_msg_store"

    invoke-interface {v0, v11}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_4

    .line 1872
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1873
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v11, "getInstance"

    const/4 v12, 0x1

    new-array v13, v12, [Ljava/lang/Class;

    const-class v14, Landroid/content/Context;

    aput-object v14, v13, v9

    invoke-virtual {v0, v11, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v11

    .line 1874
    .local v11, "cldGetInstance":Ljava/lang/reflect/Method;
    new-array v13, v12, [Ljava/lang/Object;

    iget-object v14, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v14}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v14

    aput-object v14, v13, v9

    const/4 v14, 0x0

    invoke-virtual {v11, v14, v13}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 1875
    .local v13, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v13, :cond_3

    .line 1876
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    if-nez v15, :cond_2

    goto :goto_2

    .line 1877
    :cond_2
    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v14

    invoke-virtual {v14}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v14

    :goto_2
    nop

    .line 1878
    .local v14, "line":Ljava/lang/String;
    const-string/jumbo v15, "receiveRCSMessage"

    const/4 v12, 0x3

    new-array v9, v12, [Ljava/lang/Class;

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v18, v9, v17

    const-class v18, Ljava/lang/String;

    const/16 v16, 0x1

    aput-object v18, v9, v16

    const-class v18, Ljava/lang/String;

    const/16 v19, 0x2

    aput-object v18, v9, v19

    invoke-virtual {v0, v15, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    .line 1879
    .local v9, "method":Ljava/lang/reflect/Method;
    new-array v12, v12, [Ljava/lang/Object;

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v15

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v17, 0x0

    aput-object v15, v12, v17

    invoke-virtual {v10}, Lcom/sec/internal/ims/im/ImMessage;->getImdnId()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    aput-object v15, v12, v16

    aput-object v14, v12, v19

    invoke-static {v9, v13, v12}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1887
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v9    # "method":Ljava/lang/reflect/Method;
    .end local v11    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v13    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v14    # "line":Ljava/lang/String;
    :cond_3
    goto :goto_3

    .line 1885
    :catch_0
    move-exception v0

    .line 1886
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_3

    .line 1881
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1883
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 1884
    sget-object v9, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "call cloud message service exception. "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v11}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1887
    nop

    .line 1890
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_4
    :goto_3
    monitor-exit p0

    return-object v10

    .line 1822
    .end local v4    # "phoneId":I
    .end local v5    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local v6    # "maapTrafficType":Ljava/lang/String;
    .end local v10    # "msg":Lcom/sec/internal/ims/im/ImMessage;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "event":Lcom/sec/internal/ims/im/event/ImIncomingMessageEvent;
    .end local p4    # "network":Landroid/net/Network;
    .end local p5    # "suggestion":Ljava/lang/String;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewIncomingMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;Landroid/net/Network;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 20
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "event"    # Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    .param p4, "network"    # Landroid/net/Network;

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    monitor-enter p0

    .line 1903
    :try_start_0
    iget-object v0, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/im/MessageBase;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v0

    .line 1905
    .local v0, "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    iget-boolean v4, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsPublicAccountMsg:Z

    if-eqz v4, :cond_0

    .line 1906
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    move-object v0, v4

    goto :goto_0

    .line 1905
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    move-object v4, v0

    .line 1909
    .end local v0    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .local v4, "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    :goto_0
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    move v5, v0

    .line 1911
    .local v5, "phoneId":I
    iget-boolean v0, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsLMM:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_LARGE_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->SLM_PAGER_MODE:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    :goto_1
    move-object v6, v0

    .line 1913
    .local v6, "messagingTech":Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    iget-object v0, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v5, v0}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractImDirection(ILcom/sec/internal/ims/im/ImCpimNamespaces;)Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v0

    move-object v7, v0

    .line 1914
    .local v7, "direction":Lcom/sec/internal/ims/im/ImDirection;
    iget-object v0, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mCpimNamespaces:Lcom/sec/internal/ims/im/ImCpimNamespaces;

    invoke-static {v0}, Lcom/sec/internal/ims/util/ImCpimNamespacesHelper;->extractMaapTrafficType(Lcom/sec/internal/ims/im/ImCpimNamespaces;)Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    .line 1916
    .local v8, "maapTrafficType":Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1917
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1918
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1919
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1920
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v0

    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1921
    invoke-virtual {v9, v5}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1922
    invoke-virtual {v9, v5}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1923
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mBody:Ljava/lang/String;

    .line 1924
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mSender:Lcom/sec/ims/util/ImsUri;

    .line 1925
    invoke-virtual {v9, v5, v10}, Lcom/sec/internal/ims/im/ImModule;->normalizeUri(ILcom/sec/ims/util/ImsUri;)Lcom/sec/ims/util/ImsUri;

    move-result-object v9

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mUserAlias:Ljava/lang/String;

    .line 1926
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnMessageId:Ljava/lang/String;

    .line 1927
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v9, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mOriginalToHdr:Ljava/lang/String;

    .line 1928
    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnIdOriginalTo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1929
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1930
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1931
    const/4 v9, 0x1

    invoke-virtual {v0, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContentType:Ljava/lang/String;

    .line 1932
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v10, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1933
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mDispositionNotification:Ljava/util/Set;

    .line 1934
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1935
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1937
    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    if-eqz v10, :cond_2

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnTime:Ljava/util/Date;

    invoke-virtual {v10}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    goto :goto_2

    .line 1938
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    .line 1936
    :goto_2
    invoke-virtual {v0, v10, v11}, Lcom/sec/internal/ims/im/ImMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImdnRecRouteList:Ljava/util/List;

    .line 1939
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnRecordRouteList(Ljava/util/List;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1940
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mDeviceName:Ljava/lang/String;

    .line 1941
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deviceName(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mReliableMessage:Ljava/lang/String;

    .line 1942
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-boolean v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mExtraFt:Z

    .line 1943
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1944
    invoke-virtual {v10, v5}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1945
    sget-object v10, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    const/4 v11, 0x0

    if-ne v7, v10, :cond_3

    .line 1946
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v10

    goto :goto_3

    :cond_3
    move v10, v11

    .line 1945
    :goto_3
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-boolean v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mIsRoutingMsg:Z

    .line 1947
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isRoutingMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mRoutingType:Lcom/sec/internal/ims/im/MessageBase$RoutingType;

    .line 1948
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->routingType(Lcom/sec/internal/ims/im/MessageBase$RoutingType;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v10, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mImExtensionMNOHeaders:Ljava/util/Map;

    .line 1949
    invoke-static {v10}, Lcom/sec/internal/ims/util/ImExtensionMNOHeadersHelper;->isVM2TextMsg(Ljava/util/Map;)Z

    move-result v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isVM2TextMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1950
    move-object/from16 v10, p4

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v12, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mConversationId:Ljava/lang/String;

    .line 1951
    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/im/ImMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v12, v3, Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;->mContributionId:Ljava/lang/String;

    .line 1952
    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1953
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1954
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1955
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1956
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0

    move-object v12, v0

    .line 1958
    .local v12, "msg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-direct {v1, v12}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1959
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1960
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v13, "central_msg_store"

    invoke-interface {v0, v13}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_6

    .line 1962
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1963
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v13, "getInstance"

    new-array v14, v9, [Ljava/lang/Class;

    const-class v15, Landroid/content/Context;

    aput-object v15, v14, v11

    invoke-virtual {v0, v13, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 1964
    .local v13, "cldGetInstance":Ljava/lang/reflect/Method;
    new-array v14, v9, [Ljava/lang/Object;

    iget-object v15, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v15

    aput-object v15, v14, v11

    const/4 v15, 0x0

    invoke-virtual {v13, v15, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 1965
    .local v14, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v14, :cond_5

    .line 1966
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v16

    if-nez v16, :cond_4

    goto :goto_4

    .line 1967
    :cond_4
    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImMessage;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v15

    invoke-virtual {v15}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v15

    :goto_4
    nop

    .line 1968
    .local v15, "line":Ljava/lang/String;
    const-string/jumbo v9, "receiveRCSMessage"

    const/4 v11, 0x3

    new-array v2, v11, [Ljava/lang/Class;

    sget-object v18, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v18, v2, v17

    const-class v18, Ljava/lang/String;

    const/16 v16, 0x1

    aput-object v18, v2, v16

    const-class v18, Ljava/lang/String;

    const/16 v19, 0x2

    aput-object v18, v2, v19

    invoke-virtual {v0, v9, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1969
    .local v2, "method":Ljava/lang/reflect/Method;
    new-array v9, v11, [Ljava/lang/Object;

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v17, 0x0

    aput-object v11, v9, v17

    invoke-virtual {v12}, Lcom/sec/internal/ims/im/ImMessage;->getImdnId()Ljava/lang/String;

    move-result-object v11

    const/16 v16, 0x1

    aput-object v11, v9, v16

    aput-object v15, v9, v19

    invoke-static {v2, v14, v9}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1977
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "method":Ljava/lang/reflect/Method;
    .end local v13    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v14    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v15    # "line":Ljava/lang/String;
    :cond_5
    goto :goto_5

    .line 1975
    :catch_0
    move-exception v0

    .line 1976
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5

    .line 1971
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1973
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 1974
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "call cloud message service exception. "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1977
    nop

    .line 1979
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_6
    :goto_5
    monitor-exit p0

    return-object v12

    .line 1902
    .end local v4    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local v5    # "phoneId":I
    .end local v6    # "messagingTech":Lcom/sec/internal/ims/im/MessageBase$MessagingTech;
    .end local v7    # "direction":Lcom/sec/internal/ims/im/ImDirection;
    .end local v8    # "maapTrafficType":Ljava/lang/String;
    .end local v12    # "msg":Lcom/sec/internal/ims/im/ImMessage;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "event":Lcom/sec/internal/ims/im/event/SlmIncomingMessageEvent;
    .end local p4    # "network":Landroid/net/Network;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewIncomingSession(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession;
    .locals 17
    .param p1, "event"    # Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .param p3, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p4, "prefUri"    # Lcom/sec/ims/util/ImsUri;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/ims/util/ImsUri;",
            ")",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    monitor-enter p0

    .line 1600
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "makeNewIncomingSession: chatType="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " participants="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1601
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " prefUri="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1602
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1600
    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1604
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    iget-object v6, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    move v6, v0

    .line 1606
    .local v6, "phoneId":I
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    move-object v7, v0

    .line 1607
    .local v7, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1608
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1609
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1610
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1611
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1612
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator()Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 1614
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v9

    .line 1613
    invoke-static {v3, v5, v8, v9}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1615
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1616
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1617
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->preferredLineUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1618
    invoke-virtual {v8, v6}, Lcom/sec/internal/ims/im/ImModule;->getOwnPhoneNum(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownPhoneNum(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mOwnImsi:Ljava/lang/String;

    .line 1619
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    const-string v8, ""

    .line 1620
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownGroupAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mWelcomeNote:Ljava/lang/String;

    .line 1621
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->subject(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mContributionId:Ljava/lang/String;

    .line 1622
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mConversationId:Ljava/lang/String;

    .line 1623
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSdpContentType:Ljava/lang/String;

    .line 1624
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->sdpContentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    sget-object v8, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1625
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1626
    iget-boolean v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mIsDeferred:Z

    const/4 v9, 0x0

    if-eqz v8, :cond_0

    move-object v8, v9

    goto :goto_0

    :cond_0
    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mRawHandle:Ljava/lang/Object;

    :goto_0
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->rawHandle(Ljava/lang/Object;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v2, Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;->mSessionType:Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;

    .line 1627
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->sessionType(Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent$ImSessionType;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1628
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1629
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    move-object v8, v0

    .line 1631
    .local v8, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-direct {v1, v8}, Lcom/sec/internal/ims/im/ImCache;->registerSession(Lcom/sec/internal/ims/im/ImSession;)V

    .line 1632
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerParticipant(Ljava/util/Collection;)V

    .line 1634
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1635
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v10, "central_msg_store"

    invoke-interface {v0, v10}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_2

    .line 1637
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1638
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v10, "getInstance"

    const/4 v11, 0x1

    new-array v12, v11, [Ljava/lang/Class;

    const-class v13, Landroid/content/Context;

    const/4 v14, 0x0

    aput-object v13, v12, v14

    invoke-virtual {v0, v10, v12}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v10

    .line 1639
    .local v10, "cldGetInstance":Ljava/lang/reflect/Method;
    new-array v12, v11, [Ljava/lang/Object;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v13

    aput-object v13, v12, v14

    invoke-virtual {v10, v9, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    .line 1640
    .local v9, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v9, :cond_1

    .line 1641
    const-string v12, "createSession"

    new-array v13, v11, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v13, v14

    invoke-virtual {v0, v12, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v12

    .line 1642
    .local v12, "createSessionMethod":Ljava/lang/reflect/Method;
    const-string v13, "createParticipant"

    new-array v15, v11, [Ljava/lang/Class;

    const-class v16, Ljava/lang/String;

    aput-object v16, v15, v14

    invoke-virtual {v0, v13, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v13

    .line 1643
    .local v13, "createParticipantMethod":Ljava/lang/reflect/Method;
    new-array v15, v11, [Ljava/lang/Object;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v16

    aput-object v16, v15, v14

    invoke-static {v12, v9, v15}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1644
    new-array v11, v11, [Ljava/lang/Object;

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v15

    aput-object v15, v11, v14

    invoke-static {v13, v9, v11}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1652
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v9    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v10    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v12    # "createSessionMethod":Ljava/lang/reflect/Method;
    .end local v13    # "createParticipantMethod":Ljava/lang/reflect/Method;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_1

    .line 1650
    :catch_0
    move-exception v0

    .line 1651
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 1646
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 1648
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 1649
    sget-object v9, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "call cloud message service exception. "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1652
    nop

    .line 1654
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_2
    :goto_1
    monitor-exit p0

    return-object v8

    .line 1599
    .end local v6    # "phoneId":I
    .end local v7    # "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    .end local v8    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p1    # "event":Lcom/sec/internal/ims/im/event/ImIncomingSessionEvent;
    .end local p2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p3    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p4    # "prefUri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewOutgoingFtHttpMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZLandroid/net/Network;ZZZLcom/sec/internal/ims/im/FileDisposition;Z)Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    .locals 16
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "filePath"    # Ljava/lang/String;
    .param p4, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p6, "requestMessageId"    # Ljava/lang/String;
    .param p7, "contentType"    # Ljava/lang/String;
    .param p8, "extraFt"    # Z
    .param p9, "network"    # Landroid/net/Network;
    .param p10, "Ftsms"    # Z
    .param p11, "isBroadcastMsg"    # Z
    .param p12, "isSlm"    # Z
    .param p13, "fileDisposition"    # Lcom/sec/internal/ims/im/FileDisposition;
    .param p14, "isResizable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Landroid/net/Network;",
            "ZZZ",
            "Lcom/sec/internal/ims/im/FileDisposition;",
            "Z)",
            "Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;"
        }
    .end annotation

    .local p5, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    move/from16 v3, p8

    monitor-enter p0

    .line 2220
    :try_start_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2221
    .local v4, "file":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 2222
    .local v5, "fileSize":J
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 2223
    .local v7, "fileName":Ljava/lang/String;
    iget-object v8, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v8, v0}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v8

    .line 2225
    .local v8, "phoneId":I
    if-nez p7, :cond_0

    .line 2226
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    .end local p7    # "contentType":Ljava/lang/String;
    .local v9, "contentType":Ljava/lang/String;
    goto :goto_0

    .line 2225
    .end local v9    # "contentType":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .restart local p7    # "contentType":Ljava/lang/String;
    :cond_0
    move-object/from16 v9, p7

    .line 2229
    .end local p7    # "contentType":Ljava/lang/String;
    .restart local v9    # "contentType":Ljava/lang/String;
    :goto_0
    invoke-static {}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->builder()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    move-result-object v10

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2230
    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2231
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2232
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2233
    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2234
    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2235
    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v11, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2236
    invoke-virtual {v11, v8}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2237
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2238
    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->filePath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2239
    invoke-virtual {v10, v7}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->fileName(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2240
    invoke-virtual {v10, v5, v6}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->fileSize(J)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2241
    invoke-virtual {v10, v9}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2242
    move-object/from16 v11, p4

    invoke-virtual {v10, v11}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v12, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2243
    invoke-virtual {v12, v8}, Lcom/sec/internal/ims/im/ImModule;->getUserAlias(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2244
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateImdn()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    sget-object v12, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 2245
    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2246
    invoke-static {v9}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v12

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2247
    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2248
    move-object/from16 v12, p5

    invoke-virtual {v10, v12}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2249
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v10, v13, v14}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    const/4 v13, 0x0

    .line 2250
    invoke-virtual {v10, v13}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2251
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v13

    invoke-virtual {v10, v13}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2252
    move-object/from16 v13, p6

    invoke-virtual {v10, v13}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2253
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v14

    invoke-virtual {v10, v14}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->isGroupChat(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    iget-object v14, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2254
    invoke-virtual {v14, v8}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v14

    invoke-virtual {v10, v14}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2255
    move-object/from16 v14, p13

    invoke-virtual {v10, v14}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->setFileDisposition(Lcom/sec/internal/ims/im/FileDisposition;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2256
    move-object/from16 v15, p9

    invoke-virtual {v10, v15}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->network(Landroid/net/Network;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2257
    invoke-virtual {v10, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->extraFt(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2258
    move/from16 v2, p11

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2259
    move/from16 v2, p12

    invoke-virtual {v10, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2260
    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v10

    check-cast v10, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2261
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v10, v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2262
    move/from16 v10, p14

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->isResizable(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;

    .line 2263
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage$Builder;->build()Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;

    move-result-object v0

    .line 2265
    .local v0, "msg":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2266
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->setExtraFt(Z)V

    .line 2267
    move/from16 v2, p10

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;->setFtSms(Z)V

    .line 2268
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2269
    monitor-exit p0

    return-object v0

    .line 2219
    .end local v0    # "msg":Lcom/sec/internal/ims/im/FtHttpOutgoingMessage;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "fileSize":J
    .end local v7    # "fileName":Ljava/lang/String;
    .end local v8    # "phoneId":I
    .end local v9    # "contentType":Ljava/lang/String;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "filePath":Ljava/lang/String;
    .end local p4    # "contactUri":Lcom/sec/ims/util/ImsUri;
    .end local p5    # "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .end local p6    # "requestMessageId":Ljava/lang/String;
    .end local p8    # "extraFt":Z
    .end local p9    # "network":Landroid/net/Network;
    .end local p10    # "Ftsms":Z
    .end local p11    # "isBroadcastMsg":Z
    .end local p12    # "isSlm":Z
    .end local p13    # "fileDisposition":Lcom/sec/internal/ims/im/FileDisposition;
    .end local p14    # "isResizable":Z
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewOutgoingFtMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Lcom/sec/ims/util/ImsUri;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZZLjava/lang/String;)Lcom/sec/internal/ims/im/FtMessage;
    .locals 16
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "filePath"    # Ljava/lang/String;
    .param p4, "contactUri"    # Lcom/sec/ims/util/ImsUri;
    .param p6, "requestMessageId"    # Ljava/lang/String;
    .param p7, "contentType"    # Ljava/lang/String;
    .param p8, "isPublicAccountMsg"    # Z
    .param p9, "isResizable"    # Z
    .param p10, "isBroadcastMsg"    # Z
    .param p11, "extInfo"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/lang/String;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZZ",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/im/FtMessage;"
        }
    .end annotation

    .local p5, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    monitor-enter p0

    .line 2133
    const/4 v3, 0x0

    .line 2134
    .local v3, "inReplyToContributionId":Ljava/lang/String;
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne v4, v5, :cond_0

    .line 2135
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getInReplyToContributionId()Ljava/lang/String;

    move-result-object v4

    move-object v3, v4

    .line 2136
    sget-object v4, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    move-object/from16 v5, p2

    invoke-virtual {v5, v4}, Lcom/sec/internal/ims/im/ImSession;->setDirection(Lcom/sec/internal/ims/im/ImDirection;)V

    goto :goto_0

    .line 2134
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    move-object/from16 v5, p2

    .line 2139
    :goto_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2140
    .local v4, "file":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 2141
    .local v6, "fileSize":J
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 2142
    .local v8, "fileName":Ljava/lang/String;
    iget-object v9, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v9

    .line 2144
    .local v9, "phoneId":I
    if-nez p7, :cond_1

    .line 2145
    invoke-static {v4}, Lcom/sec/internal/ims/im/ImCache;->getContentType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    .end local p7    # "contentType":Ljava/lang/String;
    .local v10, "contentType":Ljava/lang/String;
    goto :goto_1

    .line 2144
    .end local v10    # "contentType":Ljava/lang/String;
    .restart local p7    # "contentType":Ljava/lang/String;
    :cond_1
    move-object/from16 v10, p7

    .line 2148
    .end local p7    # "contentType":Ljava/lang/String;
    .restart local v10    # "contentType":Ljava/lang/String;
    :goto_1
    invoke-static {v10}, Lcom/sec/internal/ims/im/FtMessage;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v11

    .line 2150
    .local v11, "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    if-eqz p8, :cond_2

    .line 2151
    sget-object v12, Lcom/sec/internal/ims/im/MessageBase$Type;->MULTIMEDIA_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    move-object v11, v12

    .line 2154
    :cond_2
    sget-object v12, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "makeNewOutgoingFtMessage msgType: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2156
    invoke-static {}, Lcom/sec/internal/ims/im/FtMsrpMessage;->builder()Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    move-result-object v12

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2157
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2158
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2159
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v13

    invoke-virtual {v13}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2160
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->listener(Lcom/sec/internal/ims/im/FtMessageListener;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2161
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2162
    invoke-virtual {v13, v9}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2163
    invoke-virtual {v13}, Lcom/sec/internal/ims/im/ImModule;->getThumbnailTool()Lcom/sec/internal/ims/util/ThumbnailTool;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->thumbnailTool(Lcom/sec/internal/ims/util/ThumbnailTool;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v13, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2164
    invoke-virtual {v13, v9}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2165
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    sget-object v13, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 2166
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2167
    invoke-virtual {v12, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->filePath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2168
    invoke-virtual {v12, v8}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileName(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2169
    invoke-virtual {v12, v6, v7}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileSize(J)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    const/4 v13, 0x0

    .line 2170
    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->thumbnailPath(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2171
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->timeDuration(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2172
    move-object/from16 v14, p4

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v15, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2173
    invoke-virtual {v15, v9}, Lcom/sec/internal/ims/im/ImModule;->getUserAlias(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2174
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2175
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v15

    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isGroupChat(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    sget-object v15, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2176
    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2177
    invoke-virtual {v12, v11}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2178
    invoke-virtual {v12, v10}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2179
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2180
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getConversationId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2181
    invoke-virtual {v12, v3}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->inReplyToConversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2182
    move-object/from16 v13, p5

    invoke-virtual {v12, v13}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2183
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateImdn()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2184
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateFileTransferId()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->fileTransferId(Ljava/lang/String;)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2185
    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->setState(I)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2186
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v14

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2187
    move-object/from16 v14, p6

    invoke-virtual {v12, v14}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2188
    move/from16 v15, p9

    invoke-virtual {v12, v15}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isResizable(Z)Lcom/sec/internal/ims/im/FtMessage$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2189
    move/from16 v2, p10

    invoke-virtual {v12, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v12

    check-cast v12, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2190
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v2

    invoke-virtual {v12, v2}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    iget-object v12, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2191
    invoke-virtual {v12, v9}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v12

    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2192
    move-object/from16 v12, p11

    invoke-virtual {v2, v12}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->extinfo(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2193
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 2194
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;

    .line 2195
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/FtMsrpMessage$Builder;->build()Lcom/sec/internal/ims/im/FtMsrpMessage;

    move-result-object v0

    .line 2197
    .local v0, "msg":Lcom/sec/internal/ims/im/FtMessage;
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 2198
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2199
    monitor-exit p0

    return-object v0

    .line 2132
    .end local v0    # "msg":Lcom/sec/internal/ims/im/FtMessage;
    .end local v3    # "inReplyToContributionId":Ljava/lang/String;
    .end local v4    # "file":Ljava/io/File;
    .end local v6    # "fileSize":J
    .end local v8    # "fileName":Ljava/lang/String;
    .end local v9    # "phoneId":I
    .end local v10    # "contentType":Ljava/lang/String;
    .end local v11    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "filePath":Ljava/lang/String;
    .end local p4    # "contactUri":Lcom/sec/ims/util/ImsUri;
    .end local p5    # "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .end local p6    # "requestMessageId":Ljava/lang/String;
    .end local p8    # "isPublicAccountMsg":Z
    .end local p9    # "isResizable":Z
    .end local p10    # "isBroadcastMsg":Z
    .end local p11    # "extInfo":Ljava/lang/String;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewOutgoingMessage(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;ZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 16
    .param p1, "imsi"    # Ljava/lang/String;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p3, "body"    # Ljava/lang/String;
    .param p5, "contentType"    # Ljava/lang/String;
    .param p6, "requestMessageId"    # Ljava/lang/String;
    .param p7, "isSlm"    # Z
    .param p8, "isPublicAccountMsg"    # Z
    .param p9, "isBroadcastMsg"    # Z
    .param p10, "isGLSMsg"    # Z
    .param p11, "deviceName"    # Ljava/lang/String;
    .param p12, "reliableMessage"    # Ljava/lang/String;
    .param p13, "xmsMessage"    # Ljava/lang/String;
    .param p14, "isTemporary"    # Z
    .param p15, "maapTrafficType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/internal/ims/im/NotificationStatus;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZZZ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/im/ImMessage;"
        }
    .end annotation

    .local p4, "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    monitor-enter p0

    .line 1757
    if-eqz p8, :cond_0

    .line 1758
    :try_start_0
    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT_PUBLICACCOUNT:Lcom/sec/internal/ims/im/MessageBase$Type;

    .local v2, "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    goto :goto_0

    .line 1756
    .end local v2    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "body":Ljava/lang/String;
    .end local p4    # "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .end local p5    # "contentType":Ljava/lang/String;
    .end local p6    # "requestMessageId":Ljava/lang/String;
    .end local p7    # "isSlm":Z
    .end local p8    # "isPublicAccountMsg":Z
    .end local p9    # "isBroadcastMsg":Z
    .end local p10    # "isGLSMsg":Z
    .end local p11    # "deviceName":Ljava/lang/String;
    .end local p12    # "reliableMessage":Ljava/lang/String;
    .end local p13    # "xmsMessage":Ljava/lang/String;
    .end local p14    # "isTemporary":Z
    .end local p15    # "maapTrafficType":Ljava/lang/String;
    :catchall_0
    move-exception v0

    goto/16 :goto_2

    .line 1759
    .restart local p1    # "imsi":Ljava/lang/String;
    .restart local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .restart local p3    # "body":Ljava/lang/String;
    .restart local p4    # "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .restart local p5    # "contentType":Ljava/lang/String;
    .restart local p6    # "requestMessageId":Ljava/lang/String;
    .restart local p7    # "isSlm":Z
    .restart local p8    # "isPublicAccountMsg":Z
    .restart local p9    # "isBroadcastMsg":Z
    .restart local p10    # "isGLSMsg":Z
    .restart local p11    # "deviceName":Ljava/lang/String;
    .restart local p12    # "reliableMessage":Ljava/lang/String;
    .restart local p13    # "xmsMessage":Ljava/lang/String;
    .restart local p14    # "isTemporary":Z
    .restart local p15    # "maapTrafficType":Ljava/lang/String;
    :cond_0
    if-eqz p10, :cond_1

    .line 1760
    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    .restart local v2    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    goto :goto_0

    .line 1762
    .end local v2    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    :cond_1
    invoke-static/range {p5 .. p5}, Lcom/sec/internal/ims/im/MessageBase;->getType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Type;

    move-result-object v2

    .line 1765
    .restart local v2    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    :goto_0
    const/4 v3, 0x0

    .line 1766
    .local v3, "flagMask":I
    if-eqz p14, :cond_2

    .line 1767
    const/4 v3, 0x2

    .line 1770
    :cond_2
    iget-object v4, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v4, v0}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v4

    .line 1772
    .local v4, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1773
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1774
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v5

    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1775
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1776
    invoke-virtual {v6, v4}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1777
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1778
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1779
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1780
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v6

    if-eqz v6, :cond_3

    const/4 v6, 0x0

    goto :goto_1

    .line 1781
    :cond_3
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v6

    .line 1780
    :goto_1
    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->remoteUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1782
    move-object/from16 v6, p3

    invoke-virtual {v5, v6}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1783
    invoke-virtual {v7, v4}, Lcom/sec/internal/ims/im/ImModule;->getUserAlias(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->userAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1784
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateImdn()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1785
    move-object/from16 v7, p4

    invoke-virtual {v5, v7}, Lcom/sec/internal/ims/im/ImMessage$Builder;->dispNotification(Ljava/util/Set;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1786
    move-object/from16 v8, p5

    invoke-virtual {v5, v8}, Lcom/sec/internal/ims/im/ImMessage$Builder;->contentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v9, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1787
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v9, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1788
    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1789
    invoke-virtual {v5, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1790
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsSize()I

    move-result v9

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->notDisplayedCounter(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1791
    move-object/from16 v9, p6

    invoke-virtual {v5, v9}, Lcom/sec/internal/ims/im/ImMessage$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1792
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v5, v10, v11}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1793
    invoke-virtual/range {p2 .. p2}, Lcom/sec/internal/ims/im/ImSession;->getPreferredLineUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v10

    invoke-virtual {v5, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->preferredUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1794
    move/from16 v10, p7

    invoke-virtual {v5, v10}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isSlmSvcMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1795
    move/from16 v11, p9

    invoke-virtual {v5, v11}, Lcom/sec/internal/ims/im/ImMessage$Builder;->isBroadcastMsg(Z)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1796
    move-object/from16 v12, p11

    invoke-virtual {v5, v12}, Lcom/sec/internal/ims/im/ImMessage$Builder;->deviceName(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1797
    move-object/from16 v13, p12

    invoke-virtual {v5, v13}, Lcom/sec/internal/ims/im/ImMessage$Builder;->reliableMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1798
    move-object/from16 v14, p13

    invoke-virtual {v5, v14}, Lcom/sec/internal/ims/im/ImMessage$Builder;->xmsMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v15, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1799
    invoke-virtual {v15, v4}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v15

    invoke-virtual {v5, v15}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1800
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->simIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1801
    move-object/from16 v15, p15

    invoke-virtual {v5, v15}, Lcom/sec/internal/ims/im/ImMessage$Builder;->maapTrafficType(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v0, Lcom/sec/internal/ims/im/MessageBase$MessagingTech;->NORMAL:Lcom/sec/internal/ims/im/MessageBase$MessagingTech;

    .line 1802
    invoke-virtual {v5, v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->messagingTech(Lcom/sec/internal/ims/im/MessageBase$MessagingTech;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1803
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImMessage$Builder;->flagMask(I)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1804
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0

    .line 1806
    .local v0, "msg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    .line 1807
    invoke-virtual {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->addToPendingList(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1808
    monitor-exit p0

    return-object v0

    .line 1756
    .end local v0    # "msg":Lcom/sec/internal/ims/im/ImMessage;
    .end local v2    # "msgType":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local v3    # "flagMask":I
    .end local v4    # "phoneId":I
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p3    # "body":Ljava/lang/String;
    .end local p4    # "disposition":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/internal/ims/im/NotificationStatus;>;"
    .end local p5    # "contentType":Ljava/lang/String;
    .end local p6    # "requestMessageId":Ljava/lang/String;
    .end local p7    # "isSlm":Z
    .end local p8    # "isPublicAccountMsg":Z
    .end local p9    # "isBroadcastMsg":Z
    .end local p10    # "isGLSMsg":Z
    .end local p11    # "deviceName":Ljava/lang/String;
    .end local p12    # "reliableMessage":Ljava/lang/String;
    .end local p13    # "xmsMessage":Ljava/lang/String;
    .end local p14    # "isTemporary":Z
    .end local p15    # "maapTrafficType":Ljava/lang/String;
    :goto_2
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewOutgoingSession(Ljava/lang/String;Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;
    .locals 19
    .param p1, "imsi"    # Ljava/lang/String;
    .param p3, "chatType"    # Lcom/sec/internal/ims/im/ChatData$ChatType;
    .param p4, "preferredLineUri"    # Lcom/sec/ims/util/ImsUri;
    .param p5, "subject"    # Ljava/lang/String;
    .param p6, "sdpContentType"    # Ljava/lang/String;
    .param p7, "threadId"    # I
    .param p8, "requestMessageId"    # Ljava/lang/String;
    .param p9, "iconPath"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ChatData$ChatType;",
            "Lcom/sec/ims/util/ImsUri;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/sec/internal/ims/im/ImSession;"
        }
    .end annotation

    .local p2, "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    monitor-enter p0

    .line 1522
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "makeNewOutgoingSession: chatType="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " participants="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1523
    invoke-static/range {p2 .. p2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " prefUri="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1524
    invoke-static/range {p4 .. p4}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " imsi= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p1 .. p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1522
    invoke-static {v0, v6}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1526
    const/4 v0, 0x0

    .line 1528
    .local v0, "conversationId":Ljava/lang/String;
    iget-object v6, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6, v2}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v6

    .line 1529
    .local v6, "phoneId":I
    iget-object v7, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v7, v6}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v7

    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImConfig;->getImMsgTech()Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    move-result-object v7

    sget-object v8, Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;->CPM:Lcom/sec/internal/ims/im/ImConfig$ImMsgTech;

    if-ne v7, v8, :cond_1

    .line 1530
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateConversationId()Ljava/lang/String;

    move-result-object v7

    move-object v0, v7

    .line 1531
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 1532
    move-object v7, v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v7

    :goto_0
    move-object v8, v0

    .local v7, "contributionId":Ljava/lang/String;
    goto :goto_1

    .line 1534
    .end local v7    # "contributionId":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateContributionId()Ljava/lang/String;

    move-result-object v7

    move-object v8, v0

    .line 1537
    .end local v0    # "conversationId":Ljava/lang/String;
    .restart local v7    # "contributionId":Ljava/lang/String;
    .local v8, "conversationId":Ljava/lang/String;
    :goto_1
    new-instance v0, Lcom/sec/internal/ims/im/ImSession$Builder;

    invoke-direct {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;-><init>()V

    move-object v9, v0

    .line 1538
    .local v9, "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->looper(Landroid/os/Looper;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1539
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->listener(Lcom/sec/internal/ims/im/ImSessionListener;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1540
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1541
    invoke-direct/range {p0 .. p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1542
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1543
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1545
    invoke-static/range {p3 .. p3}, Lcom/sec/internal/ims/im/ChatData$ChatType;->isGroupChat(Lcom/sec/internal/ims/im/ChatData$ChatType;)Z

    move-result v10

    .line 1544
    invoke-static {v3, v5, v2, v10}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateChatId(Ljava/util/Set;Lcom/sec/ims/util/ImsUri;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1546
    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImSession$Builder;->participantsUri(Ljava/util/Collection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1547
    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImSession$Builder;->chatType(Lcom/sec/internal/ims/im/ChatData$ChatType;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1548
    invoke-virtual {v0, v5}, Lcom/sec/internal/ims/im/ImSession$Builder;->preferredLineUri(Lcom/sec/ims/util/ImsUri;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v10, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1549
    invoke-virtual {v10, v6}, Lcom/sec/internal/ims/im/ImModule;->getOwnPhoneNum(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownPhoneNum(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1550
    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownSimIMSI(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    const-string v10, ""

    .line 1551
    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->ownGroupAlias(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1552
    move-object/from16 v10, p5

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImSession$Builder;->subject(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1553
    move-object/from16 v11, p9

    invoke-virtual {v0, v11}, Lcom/sec/internal/ims/im/ImSession$Builder;->iconPath(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1554
    move-object/from16 v12, p6

    invoke-virtual {v0, v12}, Lcom/sec/internal/ims/im/ImSession$Builder;->sdpContentType(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1555
    move/from16 v13, p7

    invoke-virtual {v0, v13}, Lcom/sec/internal/ims/im/ImSession$Builder;->threadId(I)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1556
    move-object/from16 v14, p8

    invoke-virtual {v0, v14}, Lcom/sec/internal/ims/im/ImSession$Builder;->requestMessageId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1557
    invoke-virtual {v0, v7}, Lcom/sec/internal/ims/im/ImSession$Builder;->contributionId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1558
    invoke-virtual {v0, v8}, Lcom/sec/internal/ims/im/ImSession$Builder;->conversationId(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    sget-object v15, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1559
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/im/ImSession$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    iget-object v15, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1560
    invoke-virtual {v0, v15}, Lcom/sec/internal/ims/im/ImSession$Builder;->getter(Lcom/sec/internal/ims/im/IGetter;)Lcom/sec/internal/ims/im/ImSession$Builder;

    move-result-object v0

    .line 1561
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession$Builder;->build()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    move-object v15, v0

    .line 1563
    .local v15, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-direct {v1, v15}, Lcom/sec/internal/ims/im/ImCache;->registerSession(Lcom/sec/internal/ims/im/ImSession;)V

    .line 1564
    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImSession;->getParticipants()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/im/ImCache;->registerParticipant(Ljava/util/Collection;)V

    .line 1566
    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1567
    invoke-virtual {v0, v6}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v2, "central_msg_store"

    invoke-interface {v0, v2}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    .line 1569
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1570
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v2, "getInstance"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v16, Landroid/content/Context;

    const/16 v17, 0x0

    aput-object v16, v4, v17

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1571
    .local v2, "cldGetInstance":Ljava/lang/reflect/Method;
    new-array v4, v3, [Ljava/lang/Object;

    iget-object v3, v1, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v3

    aput-object v3, v4, v17

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1572
    .local v3, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v3, :cond_2

    .line 1573
    const-string v4, "createSession"

    move-object/from16 v16, v2

    const/4 v2, 0x1

    .end local v2    # "cldGetInstance":Ljava/lang/reflect/Method;
    .local v16, "cldGetInstance":Ljava/lang/reflect/Method;
    new-array v5, v2, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v5, v17

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1574
    .local v2, "createSessionMethod":Ljava/lang/reflect/Method;
    const-string v4, "createParticipant"
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move/from16 v18, v6

    const/4 v5, 0x1

    .end local v6    # "phoneId":I
    .local v18, "phoneId":I
    :try_start_2
    new-array v6, v5, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v6, v17

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 1575
    .local v4, "createParticipantMethod":Ljava/lang/reflect/Method;
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v17

    invoke-static {v2, v3, v6}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1576
    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    invoke-virtual {v15}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v17

    invoke-static {v4, v3, v5}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 1582
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "createSessionMethod":Ljava/lang/reflect/Method;
    .end local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v4    # "createParticipantMethod":Ljava/lang/reflect/Method;
    .end local v16    # "cldGetInstance":Ljava/lang/reflect/Method;
    :catch_0
    move-exception v0

    goto :goto_3

    .line 1578
    :catch_1
    move-exception v0

    goto :goto_4

    .line 1572
    .end local v18    # "phoneId":I
    .restart local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .local v2, "cldGetInstance":Ljava/lang/reflect/Method;
    .restart local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .restart local v6    # "phoneId":I
    :cond_2
    move-object/from16 v16, v2

    move/from16 v18, v6

    .line 1584
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v6    # "phoneId":I
    .restart local v18    # "phoneId":I
    :goto_2
    goto :goto_5

    .line 1582
    .end local v18    # "phoneId":I
    .restart local v6    # "phoneId":I
    :catch_2
    move-exception v0

    move/from16 v18, v6

    .line 1583
    .end local v6    # "phoneId":I
    .local v0, "e":Ljava/lang/Exception;
    .restart local v18    # "phoneId":I
    :goto_3
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_5

    .line 1578
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v18    # "phoneId":I
    .restart local v6    # "phoneId":I
    :catch_3
    move-exception v0

    move/from16 v18, v6

    .line 1580
    .end local v6    # "phoneId":I
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    .restart local v18    # "phoneId":I
    :goto_4
    invoke-virtual {v0}, Ljava/lang/ReflectiveOperationException;->printStackTrace()V

    .line 1581
    sget-object v2, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "call cloud message service exception. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1584
    nop

    .end local v0    # "e":Ljava/lang/ReflectiveOperationException;
    goto :goto_5

    .line 1567
    .end local v18    # "phoneId":I
    .restart local v6    # "phoneId":I
    :cond_3
    move/from16 v18, v6

    .end local v6    # "phoneId":I
    .restart local v18    # "phoneId":I
    goto :goto_5

    .line 1566
    .end local v18    # "phoneId":I
    .restart local v6    # "phoneId":I
    :cond_4
    move/from16 v18, v6

    .line 1586
    .end local v6    # "phoneId":I
    .restart local v18    # "phoneId":I
    :goto_5
    monitor-exit p0

    return-object v15

    .line 1521
    .end local v7    # "contributionId":Ljava/lang/String;
    .end local v8    # "conversationId":Ljava/lang/String;
    .end local v9    # "sb":Lcom/sec/internal/ims/im/ImSession$Builder;
    .end local v15    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v18    # "phoneId":I
    .end local p1    # "imsi":Ljava/lang/String;
    .end local p2    # "participants":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local p3    # "chatType":Lcom/sec/internal/ims/im/ChatData$ChatType;
    .end local p4    # "preferredLineUri":Lcom/sec/ims/util/ImsUri;
    .end local p5    # "subject":Ljava/lang/String;
    .end local p6    # "sdpContentType":Ljava/lang/String;
    .end local p7    # "threadId":I
    .end local p8    # "requestMessageId":Ljava/lang/String;
    .end local p9    # "iconPath":Ljava/lang/String;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized makeNewSystemUserMessage(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 1
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "participants"    # Ljava/lang/String;
    .param p3, "type"    # Lcom/sec/internal/ims/im/MessageBase$Type;

    monitor-enter p0

    .line 2027
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/sec/internal/ims/im/ImCache;->makeNewSystemUserMessage(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Lcom/sec/internal/ims/im/MessageBase$Type;Ljava/util/Date;)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p2    # "participants":Ljava/lang/String;
    .end local p3    # "type":Lcom/sec/internal/ims/im/MessageBase$Type;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized makeNewSystemUserMessage(Lcom/sec/internal/ims/im/ImSession;Ljava/lang/String;Lcom/sec/internal/ims/im/MessageBase$Type;Ljava/util/Date;)Lcom/sec/internal/ims/im/ImMessage;
    .locals 4
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .param p2, "participants"    # Ljava/lang/String;
    .param p3, "type"    # Lcom/sec/internal/ims/im/MessageBase$Type;
    .param p4, "date"    # Ljava/util/Date;

    monitor-enter p0

    .line 1994
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getOwnImsi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->getPhoneIdByIMSI(Ljava/lang/String;)I

    move-result v0

    .line 1995
    .local v0, "phoneId":I
    invoke-static {}, Lcom/sec/internal/ims/im/ImMessage;->builder()Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1996
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->module(Lcom/sec/internal/ims/im/IModuleInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1997
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->getImHandler()Lcom/sec/internal/ims/im/IImServiceInterface;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imsService(Lcom/sec/internal/ims/im/IImServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 1998
    invoke-static {}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getInstance()Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sec/internal/ims/imsservice/handler/HandlerFactory;->getSlmHandler()Lcom/sec/internal/ims/im/ISlmServiceInterface;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->slmService(Lcom/sec/internal/ims/im/ISlmServiceInterface;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 1999
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->listener(Lcom/sec/internal/ims/im/ImMessageListener;)Lcom/sec/internal/ims/im/ImMessage$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2000
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig(I)Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->config(Lcom/sec/internal/ims/im/ImConfig;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2001
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->uriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2002
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->chatId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2003
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->body(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2004
    invoke-static {}, Lcom/sec/internal/ims/util/StringIdGenerator;->generateImdn()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->imdnId(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v2, Lcom/sec/internal/ims/im/ImDirection;->IRRELEVANT:Lcom/sec/internal/ims/im/ImDirection;

    .line 2005
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->direction(Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    sget-object v2, Lcom/sec/internal/ims/im/MessageBase$Status;->UNREAD:Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 2006
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->status(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2007
    invoke-virtual {v1, p3}, Lcom/sec/internal/ims/im/ImMessage$Builder;->type(Lcom/sec/internal/ims/im/MessageBase$Type;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2008
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImMessage$Builder;->insertedTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2009
    if-nez p4, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    goto :goto_0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    invoke-virtual {p4}, Ljava/util/Date;->getTime()J

    move-result-wide v2

    :goto_0
    invoke-virtual {v1, v2, v3}, Lcom/sec/internal/ims/im/ImMessage$Builder;->sentTimestamp(J)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2010
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/im/ImMessage$Builder;->mnoStrategy(Lcom/sec/internal/ims/im/strategy/IMnoStrategy;)Lcom/sec/internal/ims/im/MessageBase$Builder;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage$Builder;

    .line 2011
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImMessage$Builder;->build()Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v1

    .line 2013
    .local v1, "msg":Lcom/sec/internal/ims/im/ImMessage;
    invoke-direct {p0, v1}, Lcom/sec/internal/ims/im/ImCache;->registerMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2014
    monitor-exit p0

    return-object v1

    .line 1993
    .end local v0    # "phoneId":I
    .end local v1    # "msg":Lcom/sec/internal/ims/im/ImMessage;
    .end local p1    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p2    # "participants":Ljava/lang/String;
    .end local p3    # "type":Lcom/sec/internal/ims/im/MessageBase$Type;
    .end local p4    # "date":Ljava/util/Date;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public queryChatMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 933
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryChatMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryFtMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 948
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryFtMessagesForTapi([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized queryMessageForOpenApi(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 1
    .param p1, "msgId"    # Ljava/lang/String;

    monitor-enter p0

    .line 1503
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImPersister;->queryMessage(Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "msgId":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public queryMessageNotification([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 977
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryMessageNotification([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 919
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public queryParticipants([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 963
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->queryParticipants([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 1
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .line 894
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/sec/internal/ims/im/ImPersister;->querySessions([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized readMessagesforCloudSync(ILjava/util/List;)V
    .locals 8
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    monitor-enter p0

    .line 2510
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 2511
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getRcsStrategy(I)Lcom/sec/internal/ims/im/strategy/IMnoStrategy;

    move-result-object v0

    const-string v1, "central_msg_store"

    invoke-interface {v0, v1}, Lcom/sec/internal/ims/im/strategy/IMnoStrategy;->boolSetting(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2512
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "readMessagesforCloudSync: list "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2514
    :try_start_1
    const-string v0, "com.sec.internal.ims.cmstore.CloudMessageServiceWrapper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 2515
    .local v0, "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-string v1, "getInstance"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 2516
    .local v1, "cldGetInstance":Ljava/lang/reflect/Method;
    const/4 v3, 0x0

    new-array v4, v2, [Ljava/lang/Object;

    iget-object v6, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImModule;->getContext()Landroid/content/Context;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v1, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2517
    .local v3, "cldMsgServiceObj":Ljava/lang/Object;
    if-eqz v3, :cond_0

    if-eqz p2, :cond_0

    .line 2518
    const-string/jumbo v4, "readRCSMessageList"

    new-array v6, v2, [Ljava/lang/Class;

    const-class v7, Ljava/util/List;

    aput-object v7, v6, v5

    invoke-virtual {v0, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 2519
    .local v4, "method":Ljava/lang/reflect/Method;
    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v5

    invoke-static {v4, v3, v2}, Lcom/sec/ims/extensions/ReflectionUtils;->invoke(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2527
    .end local v0    # "cldMsgServiceClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "cldGetInstance":Ljava/lang/reflect/Method;
    .end local v3    # "cldMsgServiceObj":Ljava/lang/Object;
    .end local v4    # "method":Ljava/lang/reflect/Method;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    goto :goto_0

    .line 2525
    :catch_0
    move-exception v0

    .line 2526
    .local v0, "e":Ljava/lang/Exception;
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    .line 2521
    .end local v0    # "e":Ljava/lang/Exception;
    :catch_1
    move-exception v0

    .line 2523
    .local v0, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .line 2524
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "call cloud message service exception. "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 2527
    nop

    .line 2529
    .end local v0    # "e":Ljava/lang/NoSuchMethodException;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    .line 2509
    .end local p1    # "phoneId":I
    .end local p2    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public removeActiveSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 2774
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2775
    return-void
.end method

.method public declared-synchronized removeFromChatbotRoleUris(Lcom/sec/ims/util/ImsUri;)V
    .locals 3
    .param p1, "uri"    # Lcom/sec/ims/util/ImsUri;

    monitor-enter p0

    .line 2873
    if-eqz p1, :cond_1

    :try_start_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsLoaded:Z

    if-eqz v0, :cond_1

    .line 2874
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "removeFromChatbotRoleUris: uri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    .line 2875
    invoke-static {v2}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2874
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2876
    iget-boolean v0, p0, Lcom/sec/internal/ims/im/ImCache;->mIsChatbotRoleUrisLoaded:Z

    if-nez v0, :cond_0

    .line 2877
    invoke-direct {p0}, Lcom/sec/internal/ims/im/ImCache;->loadChatbotRoleUris()V

    .line 2879
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mChatbotRoleUris:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2872
    .end local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    .line 2881
    .restart local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .restart local p1    # "uri":Lcom/sec/ims/util/ImsUri;
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public removeFromPendingList(I)V
    .locals 4
    .param p1, "id"    # I

    .line 2697
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v0

    .line 2698
    .local v0, "msg":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v0, :cond_0

    .line 2699
    invoke-direct {p0, v0}, Lcom/sec/internal/ims/im/ImCache;->unregisterObserver(Ljava/util/Observable;)V

    .line 2700
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/im/MessageMap;->remove(I)V

    .line 2701
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "removed message from cache:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2703
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Message is not in the cache:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2705
    :goto_0
    return-void
.end method

.method public removeImCacheActionListener(Lcom/sec/internal/ims/im/IImCacheActionListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/sec/internal/ims/im/IImCacheActionListener;

    .line 184
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mListener:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 185
    return-void
.end method

.method public updateActiveSession(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 2767
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mActiveSessions:Landroid/util/LruCache;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2768
    return-void
.end method

.method public updateDesiredNotificationStatusAsDisplay(Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2839
    .local p1, "messages":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/String;>;"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 2840
    .local v0, "displayedTimestamp":Ljava/lang/Long;
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2842
    .local v2, "idStr":Ljava/lang/String;
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/ims/im/ImCache;->mPendingMessages:Lcom/sec/internal/ims/im/MessageMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/MessageMap;->get(I)Lcom/sec/internal/ims/im/MessageBase;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2847
    .local v3, "msg":Lcom/sec/internal/ims/im/MessageBase;
    nop

    .line 2848
    if-eqz v3, :cond_0

    .line 2849
    sget-object v4, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/MessageBase;->setDesiredNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 2850
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/sec/internal/ims/im/MessageBase;->setDisplayedTimestamp(J)V

    .line 2851
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/MessageBase;->getStatus()Lcom/sec/internal/ims/im/MessageBase$Status;

    move-result-object v4

    sget-object v5, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-eq v4, v5, :cond_0

    .line 2852
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/MessageBase;->setStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 2855
    .end local v2    # "idStr":Ljava/lang/String;
    :cond_0
    goto :goto_0

    .line 2843
    .end local v3    # "msg":Lcom/sec/internal/ims/im/MessageBase;
    .restart local v2    # "idStr":Ljava/lang/String;
    :catch_0
    move-exception v3

    .line 2844
    .local v3, "e":Ljava/lang/NumberFormatException;
    sget-object v4, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Number format exception while parsing id"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2845
    invoke-virtual {v3}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 2846
    goto :goto_0

    .line 2856
    .end local v2    # "idStr":Ljava/lang/String;
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 2857
    invoke-virtual {v2}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v2

    .line 2858
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 2856
    invoke-virtual {v1, p1, v2, v3, v4}, Lcom/sec/internal/ims/im/ImPersister;->updateDesiredNotificationStatusAsDisplayed(Ljava/util/Collection;IJ)V

    .line 2859
    return-void
.end method

.method public declared-synchronized updateImsi(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "ownPhoneNumber"    # Ljava/lang/String;
    .param p2, "ownImsi"    # Ljava/lang/String;

    monitor-enter p0

    .line 357
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImSession;

    .line 361
    .local v1, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getOwnPhoneNum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 362
    invoke-virtual {v1, p2}, Lcom/sec/internal/ims/im/ImSession;->setOwnImsi(Ljava/lang/String;)V

    .line 364
    .end local v1    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_1
    goto :goto_0

    .line 365
    :cond_2
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mPersister:Lcom/sec/internal/ims/im/ImPersister;

    invoke-virtual {v0, p1, p2}, Lcom/sec/internal/ims/im/ImPersister;->updateImsi(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 366
    monitor-exit p0

    return-void

    .line 358
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    .line 356
    .end local p1    # "ownPhoneNumber":Ljava/lang/String;
    .end local p2    # "ownImsi":Ljava/lang/String;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateParticipant(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .local p1, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    monitor-enter p0

    .line 2466
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache$ImCacheAction;->UPDATED:Lcom/sec/internal/ims/im/ImCache$ImCacheAction;

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/im/ImCache;->updateParticipant(Ljava/util/Collection;Lcom/sec/internal/ims/im/ImCache$ImCacheAction;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2467
    monitor-exit p0

    return-void

    .line 2465
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    .end local p1    # "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized updateUriGenerator(I)V
    .locals 3
    .param p1, "phoneId"    # I

    monitor-enter p0

    .line 392
    :try_start_0
    sget-object v0, Lcom/sec/internal/ims/im/ImCache;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "updateUriGenerator"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    iget-object v0, p0, Lcom/sec/internal/ims/im/ImCache;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImModule;->getUriGenerator(I)Lcom/sec/internal/ims/util/UriGenerator;

    move-result-object v0

    .line 394
    .local v0, "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    iget-object v1, p0, Lcom/sec/internal/ims/im/ImCache;->mImSessions:Landroid/util/LruCache;

    invoke-virtual {v1}, Landroid/util/LruCache;->snapshot()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 395
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/im/ImSession;->updateUriGenerator(Lcom/sec/internal/ims/util/UriGenerator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    goto :goto_0

    .line 397
    .end local p0    # "this":Lcom/sec/internal/ims/im/ImCache;
    :cond_0
    monitor-exit p0

    return-void

    .line 391
    .end local v0    # "uriGenerator":Lcom/sec/internal/ims/util/UriGenerator;
    .end local p1    # "phoneId":I
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
