.class public Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
.super Lcom/gsma/services/rcs/chat/IChatService$Stub;
.source "ChatServiceImpl.java"

# interfaces
.implements Lcom/sec/internal/ims/im/IChatEventListener;
.implements Lcom/sec/internal/ims/im/IMessageEventListener;
.implements Lcom/sec/internal/tapi/service/broadcaster/IRegistrationStatusBroadcaster;


# static fields
.field public static final CONTENT_TYPE:Ljava/lang/String; = "text/plain"

.field private static final LOG_TAG:Ljava/lang/String;

.field public static final SUBJECT:Ljava/lang/String; = "chat"

.field private static mChatSessions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/chat/IOneToOneChat;",
            ">;"
        }
    .end annotation
.end field

.field private static mGroupChatSessions:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Lcom/gsma/services/rcs/chat/IGroupChat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mContext:Landroid/content/Context;

.field private mGroupChatListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/chat/IGroupChatListener;",
            ">;"
        }
    .end annotation
.end field

.field private mImModule:Lcom/sec/internal/ims/im/ImModule;

.field private mLock:Ljava/lang/Object;

.field private mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

.field private mServiceListeners:Landroid/os/RemoteCallbackList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic $closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V
    .locals 1
    .param p0, "x0"    # Ljava/lang/Throwable;
    .param p1, "x1"    # Ljava/lang/AutoCloseable;

    .line 1052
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

    .line 94
    const-class v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    .line 123
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    .line 132
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    sput-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sec/internal/ims/ServiceModuleBase;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/sec/internal/ims/ServiceModuleBase;

    .line 164
    invoke-direct {p0}, Lcom/gsma/services/rcs/chat/IChatService$Stub;-><init>()V

    .line 108
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    .line 114
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    .line 137
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    .line 142
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 147
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 159
    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    .line 165
    invoke-static {p1}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    invoke-static {p2}, Lcom/sec/internal/ims/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    new-instance v0, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-direct {v0, p1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 169
    move-object v0, p2

    check-cast v0, Lcom/sec/internal/ims/im/ImModule;

    iput-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    .line 170
    iput-object p1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    .line 171
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, p0}, Lcom/sec/internal/ims/im/ImModule;->registerChatEventListener(Lcom/sec/internal/ims/im/IChatEventListener;)V

    .line 172
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->TEXT:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 173
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Type;->LOCATION:Lcom/sec/internal/ims/im/MessageBase$Type;

    invoke-virtual {v0, v1, p0}, Lcom/sec/internal/ims/im/ImModule;->registerMessageEventListener(Lcom/sec/internal/ims/im/MessageBase$Type;Lcom/sec/internal/ims/im/IMessageEventListener;)V

    .line 174
    return-void
.end method

.method public static addChatSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/ChatImpl;)V
    .locals 3
    .param p0, "contact"    # Ljava/lang/String;
    .param p1, "session"    # Lcom/sec/internal/tapi/service/api/ChatImpl;

    .line 567
    invoke-static {}, Lcom/sec/internal/ims/util/os/Debug;->isProductShip()I

    move-result v0

    if-nez v0, :cond_0

    .line 568
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add a chat session for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 570
    :cond_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Add a chat session for xxxxxxxxxxxxx"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    :goto_0
    invoke-static {p0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 573
    .local v0, "number":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v1, v0, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    return-void
.end method

.method protected static addGroupChatSession(Lcom/sec/internal/tapi/service/api/GroupChatImpl;)V
    .locals 2
    .param p0, "session"    # Lcom/sec/internal/tapi/service/api/GroupChatImpl;

    .line 704
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addGroupChatSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 706
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/GroupChatImpl;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 707
    return-void
.end method

.method private addRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .param p1, "chatIdString"    # Ljava/lang/String;
    .param p2, "idString"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 1228
    .local p3, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 1229
    .local v0, "setMsgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    if-nez v0, :cond_0

    .line 1230
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move-object v0, v1

    .line 1231
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1232
    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1234
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1236
    :goto_0
    return-void
.end method

.method private convertParticipantStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    .locals 3
    .param p1, "status"    # Lcom/sec/internal/ims/im/ImParticipant$Status;

    .line 444
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DISCONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 445
    .local v0, "pStatus":Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImParticipant$Status:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant$Status;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 469
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DISCONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    goto :goto_0

    .line 466
    :pswitch_0
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->INVITING:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 467
    goto :goto_0

    .line 463
    :pswitch_1
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->TIMEOUT:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 464
    goto :goto_0

    .line 460
    :pswitch_2
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DEPARTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 461
    goto :goto_0

    .line 457
    :pswitch_3
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->DECLINED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 458
    goto :goto_0

    .line 454
    :pswitch_4
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->CONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 455
    goto :goto_0

    .line 450
    :pswitch_5
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->INVITED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 451
    goto :goto_0

    .line 447
    :pswitch_6
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;->CONNECTED:Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    .line 448
    nop

    .line 473
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected static getChatSession(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IOneToOneChat;
    .locals 2
    .param p0, "contact"    # Ljava/lang/String;

    .line 582
    invoke-static {p0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 583
    .local v0, "number":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/gsma/services/rcs/chat/IOneToOneChat;

    return-object v1
.end method

.method protected static removeChatSession(Ljava/lang/String;)V
    .locals 2
    .param p0, "contact"    # Ljava/lang/String;

    .line 592
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeChatSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    invoke-static {p0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 594
    .local v0, "number":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    if-eqz v1, :cond_0

    if-eqz p0, :cond_0

    .line 595
    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    :cond_0
    return-void
.end method

.method protected static removeGroupChatSession(Ljava/lang/String;)V
    .locals 2
    .param p0, "chatId"    # Ljava/lang/String;

    .line 715
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeGroupChatSession()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 717
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p0}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 718
    return-void
.end method

.method public static translateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;
    .locals 2
    .param p0, "status"    # Lcom/sec/internal/ims/im/MessageBase$Status;

    .line 1369
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAY_REPORT_REQUESTED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 1370
    .local v0, "retStatus":Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENDING:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v1, p0, :cond_0

    .line 1371
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENDING:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    goto :goto_0

    .line 1372
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v1, p0, :cond_1

    .line 1373
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENT:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    goto :goto_0

    .line 1374
    :cond_1
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->FAILED:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v1, p0, :cond_2

    .line 1375
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->FAILED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    goto :goto_0

    .line 1376
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->TO_SEND:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v1, p0, :cond_3

    .line 1377
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->QUEUED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    goto :goto_0

    .line 1378
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/MessageBase$Status;->READ:Lcom/sec/internal/ims/im/MessageBase$Status;

    if-ne v1, p0, :cond_4

    .line 1379
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAYED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    .line 1381
    :cond_4
    :goto_0
    return-object v0
.end method


# virtual methods
.method public addEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 220
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addEventListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 222
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 223
    monitor-exit v0

    .line 224
    return-void

    .line 223
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addGroupChatEventListener(Lcom/gsma/services/rcs/chat/IGroupChatListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/chat/IGroupChatListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 857
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addGroupChatEventListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 859
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 860
    monitor-exit v0

    .line 861
    return-void

    .line 860
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public addOneToOneChatEventListener(Lcom/gsma/services/rcs/chat/IOneToOneChatListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/chat/IOneToOneChatListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 828
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : addOneToOneChatEventListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 830
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->addOneToOneChatEventListener(Lcom/gsma/services/rcs/chat/IOneToOneChatListener;)V

    .line 831
    monitor-exit v0

    .line 832
    return-void

    .line 831
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public canInitiateGroupChat(Lcom/gsma/services/rcs/contact/ContactId;)Z
    .locals 5
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 748
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 749
    return v0

    .line 753
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v1

    sget-object v2, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 754
    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 755
    .local v1, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getCapabilities(Ljava/lang/String;JI)Lcom/sec/ims/options/Capabilities;

    move-result-object v2

    .line 757
    .local v2, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v2, :cond_2

    sget v3, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    invoke-virtual {v2, v3}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 761
    :cond_1
    const/4 v0, 0x1

    return v0

    .line 758
    :cond_2
    :goto_0
    return v0
.end method

.method public clearMessageDeliveryExpiration(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1630
    .local p1, "arg0":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    return-void
.end method

.method public deleteGroupChat(Ljava/lang/String;)V
    .locals 3
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1023
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteGroupChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1024
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1025
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1026
    .local v0, "chatIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1027
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/sec/internal/ims/im/ImModule;->deleteChats(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 1028
    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupChatDeleted(Ljava/util/List;)V

    .line 1029
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyChangeForDelete()V

    .line 1030
    return-void
.end method

.method public deleteGroupChats()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 962
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : delete All GroupChats()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 963
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/util/Hashtable;->clear()V

    .line 965
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 966
    .local v0, "chatIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImCache;->getAllImSessions()Ljava/util/Collection;

    move-result-object v1

    .line 967
    .local v1, "sessionList":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImSession;>;"
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/ImSession;

    .line 968
    .local v3, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 969
    invoke-virtual {v3}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 971
    .end local v3    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_0
    goto :goto_0

    .line 972
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lcom/sec/internal/ims/im/ImModule;->deleteChats(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 973
    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupChatDeleted(Ljava/util/List;)V

    .line 974
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyChangeForDelete()V

    .line 975
    return-void
.end method

.method public deleteMessage(Ljava/lang/String;)V
    .locals 13
    .param p1, "msgId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1038
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : deleteMessage() msgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    sget-object v0, Lcom/gsma/services/rcs/chat/ChatLog$Message;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 1042
    .local v0, "uri":Landroid/net/Uri;
    const/4 v7, 0x0

    .line 1043
    .local v7, "chatId":Ljava/lang/String;
    const/4 v8, 0x0

    .line 1044
    .local v8, "remoteUser":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, v0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1045
    .local v1, "cursorDb":Landroid/database/Cursor;
    const/4 v2, 0x0

    if-eqz v1, :cond_4

    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 1048
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    .line 1049
    const-string v3, "chat_id"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    .line 1050
    const-string v3, "contact"

    .line 1051
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 1050
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1052
    .end local v8    # "remoteUser":Ljava/lang/String;
    .local v3, "remoteUser":Ljava/lang/String;
    invoke-static {v2, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1054
    .end local v1    # "cursorDb":Landroid/database/Cursor;
    const/4 v1, 0x0

    .line 1055
    .local v1, "isGroup":Z
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v7}, Lcom/sec/internal/ims/im/ImModule;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 1056
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1057
    const/4 v1, 0x1

    move v4, v1

    goto :goto_0

    .line 1059
    :cond_1
    move v4, v1

    .end local v1    # "isGroup":Z
    .local v4, "isGroup":Z
    :goto_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    move-object v5, v1

    .line 1060
    .local v5, "msgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v5, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1063
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object v6, v1

    .line 1064
    .local v6, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1065
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v8, 0x0

    invoke-virtual {v1, v6, v8}, Lcom/sec/internal/ims/im/ImModule;->deleteMessages(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 1066
    if-nez v4, :cond_2

    .line 1067
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1068
    :try_start_1
    new-instance v8, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v3}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1069
    .local v8, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v9, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {v8}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v5}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 1070
    .end local v8    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception v8

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v8

    .line 1072
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v9, v1

    .line 1074
    .local v9, "msgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v10

    .line 1075
    :try_start_2
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1076
    .local v1, "N":I
    sget-object v8, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "onMessagesDeleted -- listener size: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1077
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_1
    if-ge v8, v1, :cond_3

    .line 1079
    :try_start_3
    iget-object v11, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v11, v8}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v11

    check-cast v11, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    invoke-interface {v11, v7, v9}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onMessagesDeleted(Ljava/lang/String;Ljava/util/List;)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1082
    goto :goto_2

    .line 1080
    :catch_0
    move-exception v11

    .line 1081
    .local v11, "e":Landroid/os/RemoteException;
    :try_start_4
    invoke-virtual {v11}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1077
    .end local v11    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1084
    .end local v8    # "i":I
    :cond_3
    iget-object v8, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v8}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1085
    .end local v1    # "N":I
    monitor-exit v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1087
    .end local v9    # "msgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :goto_3
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyChangeForDelete()V

    .line 1088
    return-void

    .line 1085
    .restart local v9    # "msgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_1
    move-exception v1

    :try_start_5
    monitor-exit v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v1

    .line 1044
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v3    # "remoteUser":Ljava/lang/String;
    .end local v4    # "isGroup":Z
    .end local v5    # "msgs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v6    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v9    # "msgList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local v1, "cursorDb":Landroid/database/Cursor;
    .local v8, "remoteUser":Ljava/lang/String;
    :catchall_2
    move-exception v2

    .end local v0    # "uri":Landroid/net/Uri;
    .end local v1    # "cursorDb":Landroid/database/Cursor;
    .end local v7    # "chatId":Ljava/lang/String;
    .end local v8    # "remoteUser":Ljava/lang/String;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .end local p1    # "msgId":Ljava/lang/String;
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1052
    .restart local v0    # "uri":Landroid/net/Uri;
    .restart local v1    # "cursorDb":Landroid/database/Cursor;
    .restart local v7    # "chatId":Ljava/lang/String;
    .restart local v8    # "remoteUser":Ljava/lang/String;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .restart local p1    # "msgId":Ljava/lang/String;
    :catchall_3
    move-exception v3

    invoke-static {v2, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v3

    :cond_4
    :goto_4
    if-eqz v1, :cond_5

    invoke-static {v2, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1046
    :cond_5
    return-void
.end method

.method public deleteOneToOneChat(Lcom/gsma/services/rcs/contact/ContactId;)V
    .locals 17
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 983
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : deleteOneToOneChat()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 984
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tel:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 985
    .local v2, "telUri":Ljava/lang/String;
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    move-object v3, v0

    .line 986
    .local v3, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-static {v2}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 987
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    sget-object v4, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    const-string v5, ""

    invoke-virtual {v0, v3, v4, v5}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v4

    .line 989
    .local v4, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v4, :cond_0

    .line 990
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "there is no session for ft"

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 991
    return-void

    .line 993
    :cond_0
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v5

    .line 994
    .local v5, "chatId":Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "is_filetransfer != 1 and chat_id = \'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 996
    .local v6, "selection":Ljava/lang/String;
    const/4 v0, 0x0

    invoke-virtual {v1, v0, v6}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getMessages(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v7

    .line 997
    .local v7, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v7, :cond_1

    .line 998
    return-void

    .line 1000
    :cond_1
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1001
    .local v8, "listChats":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    .line 1003
    .local v9, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 1004
    .local v11, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1005
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1006
    .local v12, "uriString":Ljava/lang/String;
    iget-object v13, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v13

    .line 1007
    :try_start_0
    iget-object v14, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 1008
    invoke-static {v12}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 1009
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, v16

    check-cast v0, Ljava/util/Set;

    .line 1007
    invoke-virtual {v14, v15, v0}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 1010
    monitor-exit v13

    .line 1011
    .end local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v12    # "uriString":Ljava/lang/String;
    const/4 v0, 0x0

    goto :goto_0

    .line 1010
    .restart local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v12    # "uriString":Ljava/lang/String;
    :catchall_0
    move-exception v0

    monitor-exit v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1012
    .end local v11    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v12    # "uriString":Ljava/lang/String;
    :cond_2
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v10, 0x0

    invoke-virtual {v0, v8, v10}, Lcom/sec/internal/ims/im/ImModule;->deleteChats(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 1013
    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->removeChatSession(Ljava/lang/String;)V

    .line 1014
    invoke-virtual/range {p0 .. p0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyChangeForDelete()V

    .line 1015
    return-void
.end method

.method public deleteOneToOneChats()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 934
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteOneToOneChats()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    const-string v0, "is_filetransfer != 1"

    .line 936
    .local v0, "selection":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getMessages(ZLjava/lang/String;)Ljava/util/Map;

    move-result-object v2

    .line 937
    .local v2, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    if-nez v2, :cond_0

    .line 938
    return-void

    .line 940
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 941
    .local v3, "listChats":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    .line 943
    .local v4, "entries":Ljava/util/Set;, "Ljava/util/Set<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;>;"
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 944
    .local v6, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 945
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {p0, v7}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 946
    .local v7, "uriString":Ljava/lang/String;
    iget-object v8, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 947
    :try_start_0
    iget-object v9, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 948
    invoke-static {v7}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Set;

    .line 947
    invoke-virtual {v9, v10, v11}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageDeleted(Ljava/lang/String;Ljava/util/Set;)V

    .line 949
    monitor-exit v8

    .line 950
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v7    # "uriString":Ljava/lang/String;
    goto :goto_0

    .line 949
    .restart local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v7    # "uriString":Ljava/lang/String;
    :catchall_0
    move-exception v1

    monitor-exit v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 951
    .end local v6    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v7    # "uriString":Ljava/lang/String;
    :cond_1
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v5, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->deleteChats(Ljava/util/List;Z)Ljava/util/concurrent/FutureTask;

    .line 952
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v1}, Ljava/util/Hashtable;->clear()V

    .line 953
    invoke-virtual {p0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyChangeForDelete()V

    .line 954
    return-void
.end method

.method public getChatMessage(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IChatMessage;
    .locals 3
    .param p1, "msgId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1096
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : getChatMessage() msgId:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1097
    new-instance v0, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;

    invoke-direct {v0, p1}, Lcom/sec/internal/tapi/service/api/ChatMessageImpl;-><init>(Ljava/lang/String;)V

    .line 1098
    .local v0, "message":Lcom/gsma/services/rcs/chat/IChatMessage;
    return-object v0
.end method

.method public getConfiguration()Lcom/gsma/services/rcs/chat/IChatServiceConfiguration;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 885
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getConfiguration()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImModule;->getImConfig()Lcom/sec/internal/ims/im/ImConfig;

    move-result-object v0

    .line 887
    .local v0, "imConfig":Lcom/sec/internal/ims/im/ImConfig;
    new-instance v1, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;

    invoke-direct {v1, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceConfigurationImpl;-><init>(Lcom/sec/internal/ims/im/ImConfig;)V

    return-object v1
.end method

.method public getGroupChat(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IGroupChat;
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 814
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getGroupChat()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 816
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v0, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/gsma/services/rcs/chat/IGroupChat;

    return-object v0
.end method

.method public getMessages(ZLjava/lang/String;)Ljava/util/Map;
    .locals 10
    .param p1, "isGroup"    # Z
    .param p2, "selection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1195
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : deleteFileTransfers()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1196
    const-string v0, "chat_id"

    const-string v1, "_id"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v2

    .line 1199
    .local v2, "MESSAGES_COLUMS":[Ljava/lang/String;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v3

    .line 1200
    .local v3, "cache":Lcom/sec/internal/ims/im/ImCache;
    new-instance v4, Ljava/util/TreeMap;

    invoke-direct {v4}, Ljava/util/TreeMap;-><init>()V

    .line 1201
    .local v4, "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    const/4 v5, 0x0

    invoke-virtual {v3, v2, p2, v5, v5}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    .line 1202
    .local v6, "cursorDb":Landroid/database/Cursor;
    :try_start_0
    invoke-interface {v6}, Landroid/database/Cursor;->getCount()I

    move-result v7

    if-nez v7, :cond_0

    .line 1203
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "deleteOneToOneFileTransfers: Message not found."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1204
    nop

    .line 1220
    invoke-static {v5, v6}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1204
    return-object v5

    .line 1206
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1207
    nop

    .line 1208
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 1207
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 1209
    .local v7, "chatIdString":Ljava/lang/String;
    invoke-virtual {v3, v7}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v8

    .line 1210
    .local v8, "session":Lcom/sec/internal/ims/im/ImSession;
    if-nez v8, :cond_1

    .line 1211
    goto :goto_0

    .line 1213
    :cond_1
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v9

    if-eq v9, p1, :cond_2

    .line 1214
    goto :goto_0

    .line 1216
    :cond_2
    nop

    .line 1217
    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 1216
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    .line 1218
    .local v9, "idString":Ljava/lang/String;
    invoke-direct {p0, v7, v9, v4}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->addRecord(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1219
    .end local v7    # "chatIdString":Ljava/lang/String;
    .end local v8    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v9    # "idString":Ljava/lang/String;
    goto :goto_0

    .line 1220
    :cond_3
    invoke-static {v5, v6}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1221
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    return-object v4

    .line 1201
    .restart local v6    # "cursorDb":Landroid/database/Cursor;
    :catchall_0
    move-exception v0

    .end local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .end local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .end local v6    # "cursorDb":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .end local p1    # "isGroup":Z
    .end local p2    # "selection":Ljava/lang/String;
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1220
    .restart local v2    # "MESSAGES_COLUMS":[Ljava/lang/String;
    .restart local v3    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .restart local v4    # "msgs":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Set<Ljava/lang/String;>;>;"
    .restart local v6    # "cursorDb":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .restart local p1    # "isGroup":Z
    .restart local p2    # "selection":Ljava/lang/String;
    :catchall_1
    move-exception v1

    if-eqz v6, :cond_4

    invoke-static {v0, v6}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    :cond_4
    throw v1
.end method

.method public getOneToOneChat(Lcom/gsma/services/rcs/contact/ContactId;)Lcom/gsma/services/rcs/chat/IOneToOneChat;
    .locals 19
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 488
    move-object/from16 v1, p0

    const-string/jumbo v2, "session is error..."

    :try_start_0
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "start : openSingleChat()"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 490
    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    .line 492
    .local v3, "number":Ljava/lang/String;
    const/4 v0, 0x0

    .line 493
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v4

    .line 494
    .local v4, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-static {v3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getChatSession(Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IOneToOneChat;

    move-result-object v5

    check-cast v5, Lcom/sec/internal/tapi/service/api/ChatImpl;

    .line 496
    .local v5, "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    if-nez v5, :cond_4

    .line 497
    const/4 v6, 0x0

    .line 498
    .local v6, "findNum":Ljava/lang/String;
    invoke-virtual {v4}, Lcom/sec/internal/ims/im/ImCache;->getAllImSessions()Ljava/util/Collection;

    move-result-object v7

    .line 499
    .local v7, "sessions":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImSession;>;"
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/sec/internal/ims/im/ImSession;

    .line 500
    .local v9, "se":Lcom/sec/internal/ims/im/ImSession;
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v10

    if-nez v10, :cond_2

    .line 501
    sget-object v10, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v11, "find a session"

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 502
    invoke-virtual {v9}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v10

    .line 503
    .local v10, "strings":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v10, :cond_0

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v11

    if-nez v11, :cond_1

    .line 504
    goto :goto_0

    .line 506
    :cond_1
    const/4 v11, 0x0

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v6, v12

    .line 507
    sget-object v12, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "se.getSessionUri().toString() : "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v10, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    .line 509
    move-object v0, v9

    .line 510
    goto :goto_1

    .line 513
    .end local v9    # "se":Lcom/sec/internal/ims/im/ImSession;
    .end local v10    # "strings":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_2
    goto :goto_0

    .line 514
    .end local v6    # "findNum":Ljava/lang/String;
    .end local v7    # "sessions":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImSession;>;"
    :cond_3
    :goto_1
    move-object v6, v0

    goto :goto_3

    .line 516
    :cond_4
    invoke-virtual {v5}, Lcom/sec/internal/tapi/service/api/ChatImpl;->getCoreSession()Lcom/sec/internal/ims/im/ImSession;

    move-result-object v6

    .line 517
    .local v6, "coreSession":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v6, :cond_6

    .line 518
    sget-object v7, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Core chat session already exist: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    invoke-virtual {v6}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 520
    return-object v5

    .line 522
    :cond_5
    invoke-static {v3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->removeChatSession(Ljava/lang/String;)V

    goto :goto_2

    .line 525
    :cond_6
    invoke-static {v3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->removeChatSession(Ljava/lang/String;)V

    .line 529
    .end local v6    # "coreSession":Lcom/sec/internal/ims/im/ImSession;
    :goto_2
    move-object v6, v0

    .end local v0    # "session":Lcom/sec/internal/ims/im/ImSession;
    .local v6, "session":Lcom/sec/internal/ims/im/ImSession;
    :goto_3
    if-nez v6, :cond_7

    .line 530
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Create a new chat session with "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v15, v0

    .line 533
    .local v15, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "tel:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_4

    .line 535
    :try_start_1
    iget-object v7, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const-string v11, "chat"

    const-string/jumbo v12, "text/plain"
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_4

    const/4 v13, -0x1

    const/4 v14, 0x0

    const/4 v0, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v9, v15

    move-object/from16 v18, v15

    .end local v15    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v18, "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    move v15, v0

    :try_start_2
    invoke-virtual/range {v7 .. v17}, Lcom/sec/internal/ims/im/ImModule;->createChat(ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 536
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/im/ImSession;
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_4

    move-object v6, v0

    .line 541
    :goto_4
    goto :goto_7

    .line 539
    :catch_0
    move-exception v0

    goto :goto_5

    .line 537
    :catch_1
    move-exception v0

    goto :goto_6

    .line 539
    .end local v18    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v15    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :catch_2
    move-exception v0

    move-object/from16 v18, v15

    .line 540
    .end local v15    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    .restart local v18    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :goto_5
    :try_start_3
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_7

    .line 537
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    .end local v18    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v15    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :catch_3
    move-exception v0

    move-object/from16 v18, v15

    .line 538
    .end local v15    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    .local v0, "e":Ljava/lang/InterruptedException;
    .restart local v18    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :goto_6
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_4

    .line 544
    .end local v18    # "uriList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/sec/ims/util/ImsUri;>;"
    :cond_7
    :goto_7
    if-eqz v6, :cond_8

    .line 549
    new-instance v0, Lcom/sec/internal/tapi/service/api/ChatImpl;

    iget-object v2, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v0, v3, v6, v2}, Lcom/sec/internal/tapi/service/api/ChatImpl;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImModule;)V

    .line 551
    .end local v5    # "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .local v0, "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    invoke-static {v3, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->addChatSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/ChatImpl;)V

    .line 552
    return-object v0

    .line 545
    .end local v0    # "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .restart local v5    # "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    :cond_8
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    new-instance v0, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-direct {v0, v2}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    throw v0
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_3} :catch_4

    .line 555
    .end local v3    # "number":Ljava/lang/String;
    .end local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v5    # "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    .end local v6    # "session":Lcom/sec/internal/ims/im/ImSession;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catch_4
    move-exception v0

    .line 556
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;

    .line 1407
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 1408
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/im/ImCache;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v1

    .line 1409
    .local v1, "imSession":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v1, :cond_1

    .line 1410
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v2

    .line 1411
    .local v2, "participantsString":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v2, :cond_0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_0

    .line 1412
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    return-object v3

    .line 1414
    .end local v2    # "participantsString":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_0
    goto :goto_0

    .line 1415
    :cond_1
    sget-object v2, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "getRemoteUserByChatId: Session not found"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1417
    :goto_0
    const-string v2, ""

    return-object v2
.end method

.method public getServiceVersion()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 1429
    const/4 v0, 0x2

    return v0
.end method

.method public getUndeliveredMessages(Lcom/gsma/services/rcs/contact/ContactId;)Ljava/util/List;
    .locals 10
    .param p1, "contact"    # Lcom/gsma/services/rcs/contact/ContactId;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1145
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : getUndeliveredMessages()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1146
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    .line 1147
    .local v0, "uri":Lcom/sec/ims/util/ImsUri;
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1148
    .local v1, "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1149
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v2

    sget-object v3, Lcom/sec/internal/ims/im/ChatData$ChatType;->ONE_TO_ONE_CHAT:Lcom/sec/internal/ims/im/ChatData$ChatType;

    const-string v4, ""

    invoke-virtual {v2, v1, v3, v4}, Lcom/sec/internal/ims/im/ImCache;->getImSessionByParticipants(Ljava/util/Set;Lcom/sec/internal/ims/im/ChatData$ChatType;Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    .line 1151
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1152
    .local v3, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez v2, :cond_0

    .line 1153
    return-object v3

    .line 1155
    :cond_0
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v4

    .line 1156
    .local v4, "cache":Lcom/sec/internal/ims/im/ImCache;
    const-string v5, "_id"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    .line 1159
    .local v5, "projection":[Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "chat_id = \'"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\' and "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "notification_status"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v8, Lcom/sec/internal/ims/im/NotificationStatus;->NONE:Lcom/sec/internal/ims/im/NotificationStatus;

    .line 1161
    invoke-virtual {v8}, Lcom/sec/internal/ims/im/NotificationStatus;->getId()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " and "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "direction"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    .line 1162
    invoke-virtual {v7}, Lcom/sec/internal/ims/im/ImDirection;->getId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "is_filetransfer"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " = 0"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1163
    .local v6, "selection":Ljava/lang/String;
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v6, v7, v7}, Lcom/sec/internal/ims/im/ImCache;->queryMessages([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1164
    .local v8, "cursor":Landroid/database/Cursor;
    if-eqz v8, :cond_1

    .line 1165
    :goto_0
    :try_start_0
    invoke-interface {v8}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_1

    .line 1166
    const/4 v9, 0x0

    invoke-interface {v8, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1163
    :catchall_0
    move-exception v7

    .end local v0    # "uri":Lcom/sec/ims/util/ImsUri;
    .end local v1    # "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v3    # "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .end local v5    # "projection":[Ljava/lang/String;
    .end local v6    # "selection":Ljava/lang/String;
    .end local v8    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .end local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :try_start_1
    throw v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1169
    .restart local v0    # "uri":Lcom/sec/ims/util/ImsUri;
    .restart local v1    # "uris":Ljava/util/Set;, "Ljava/util/Set<Lcom/sec/ims/util/ImsUri;>;"
    .restart local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .restart local v3    # "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .restart local v4    # "cache":Lcom/sec/internal/ims/im/ImCache;
    .restart local v5    # "projection":[Ljava/lang/String;
    .restart local v6    # "selection":Ljava/lang/String;
    .restart local v8    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .restart local p1    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :catchall_1
    move-exception v9

    invoke-static {v7, v8}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    throw v9

    :cond_1
    if-eqz v8, :cond_2

    invoke-static {v7, v8}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->$closeResource(Ljava/lang/Throwable;Ljava/lang/AutoCloseable;)V

    .line 1170
    .end local v8    # "cursor":Landroid/database/Cursor;
    :cond_2
    return-object v3
.end method

.method public handleReceiveMessage(Lcom/sec/internal/ims/im/MessageBase;Z)V
    .locals 10
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "isBlock"    # Z

    .line 1243
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImModule;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    .line 1244
    .local v0, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v0, :cond_2

    .line 1245
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v1

    .line 1247
    .local v1, "isGroup":Z
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1248
    :try_start_0
    sget-object v3, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "start : handleReceiveMessage()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1249
    if-eqz v1, :cond_0

    .line 1250
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->receiveGroupChatMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 1252
    :cond_0
    if-eqz p2, :cond_1

    .line 1253
    monitor-exit v2

    return-void

    .line 1256
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1257
    .local v3, "uriString":Ljava/lang/String;
    new-instance v5, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v3}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1258
    .local v5, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 1259
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->RECEIVED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v9, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1258
    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1261
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 1262
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v7

    .line 1261
    invoke-virtual {v4, v6, v7, v3}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageReceived(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1264
    .end local v3    # "uriString":Ljava/lang/String;
    .end local v5    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :goto_0
    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3

    .line 1266
    .end local v1    # "isGroup":Z
    :cond_2
    :goto_1
    return-void
.end method

.method public initiateGroupChat(Ljava/util/List;Ljava/lang/String;)Lcom/gsma/services/rcs/chat/IGroupChat;
    .locals 13
    .param p2, "subject"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/gsma/services/rcs/contact/ContactId;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/gsma/services/rcs/chat/IGroupChat;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 775
    .local p1, "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/ContactId;>;"
    const-string/jumbo v0, "session is error..."

    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "start : initiateGroupChat()"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 778
    .local v1, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/contact/ContactId;

    .line 779
    .local v3, "id":Lcom/gsma/services/rcs/contact/ContactId;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "tel:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/gsma/services/rcs/contact/ContactId;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 780
    .end local v3    # "id":Lcom/gsma/services/rcs/contact/ContactId;
    goto :goto_0

    .line 783
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-string/jumbo v7, "text/plain"

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v4, v1

    move-object v6, p2

    invoke-virtual/range {v2 .. v12}, Lcom/sec/internal/ims/im/ImModule;->createChat(ILjava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZZLjava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v2

    .line 784
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/ImSession;

    .line 786
    .local v2, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v2, :cond_1

    .line 791
    new-instance v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;

    invoke-virtual {v2}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/sec/internal/tapi/service/api/GroupChatImpl;-><init>(Ljava/lang/String;)V

    .line 793
    .local v0, "groupChat":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->addGroupChatSession(Lcom/sec/internal/tapi/service/api/GroupChatImpl;)V

    .line 794
    return-object v0

    .line 787
    .end local v0    # "groupChat":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    :cond_1
    sget-object v3, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 788
    new-instance v3, Lcom/sec/internal/tapi/service/api/ServerApiException;

    invoke-direct {v3, v0}, Lcom/sec/internal/tapi/service/api/ServerApiException;-><init>(Ljava/lang/String;)V

    .end local v1    # "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .end local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .end local p1    # "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/ContactId;>;"
    .end local p2    # "subject":Ljava/lang/String;
    throw v3
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 798
    .end local v2    # "session":Lcom/sec/internal/ims/im/ImSession;
    .restart local v1    # "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    .restart local p0    # "this":Lcom/sec/internal/tapi/service/api/ChatServiceImpl;
    .restart local p1    # "contacts":Ljava/util/List;, "Ljava/util/List<Lcom/gsma/services/rcs/contact/ContactId;>;"
    .restart local p2    # "subject":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 799
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_1

    .line 796
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :catch_1
    move-exception v0

    .line 797
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 800
    .end local v0    # "e":Ljava/lang/InterruptedException;
    nop

    .line 802
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public isAllowedToInitiateGroupChat()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 730
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    sget-object v1, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->NAME:Ljava/lang/String;

    .line 731
    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getServiceModule(Ljava/lang/String;)Landroid/os/Handler;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;

    .line 732
    .local v0, "discoveryModule":Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;
    invoke-virtual {v0}, Lcom/sec/internal/ims/options/CapabilityDiscoveryModule;->getOwnCapabilities()Lcom/sec/ims/options/Capabilities;

    move-result-object v1

    .line 733
    .local v1, "capx":Lcom/sec/ims/options/Capabilities;
    if-eqz v1, :cond_1

    sget v2, Lcom/sec/ims/options/Capabilities;->FEATURE_SF_GROUP_CHAT:I

    invoke-virtual {v1, v2}, Lcom/sec/ims/options/Capabilities;->hasFeature(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 736
    :cond_0
    const/4 v2, 0x1

    return v2

    .line 734
    :cond_1
    :goto_0
    const/4 v2, 0x0

    return v2
.end method

.method public isServiceRegistered()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 195
    invoke-static {}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getInstance()Lcom/sec/internal/ims/imsservice/ImsServiceStub;

    move-result-object v0

    .line 196
    .local v0, "service":Lcom/sec/internal/ims/imsservice/ImsServiceStub;
    invoke-virtual {v0}, Lcom/sec/internal/ims/imsservice/ImsServiceStub;->getRegistrationManager()Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;

    move-result-object v1

    .line 197
    .local v1, "manager":Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 198
    return v2

    .line 201
    :cond_0
    invoke-virtual {v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;->getRegistrationInfo()[Lcom/sec/ims/ImsRegistration;

    move-result-object v3

    .line 202
    .local v3, "registration":[Lcom/sec/ims/ImsRegistration;
    array-length v4, v3

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v3, v5

    .line 203
    .local v6, "reg":Lcom/sec/ims/ImsRegistration;
    const-string v7, "im"

    invoke-virtual {v6, v7}, Lcom/sec/ims/ImsRegistration;->hasService(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 204
    const/4 v2, 0x1

    return v2

    .line 202
    .end local v6    # "reg":Lcom/sec/ims/ImsRegistration;
    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 208
    :cond_2
    return v2
.end method

.method public markMessageAsRead(Ljava/lang/String;)V
    .locals 11
    .param p1, "msgId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 898
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : markMessageAsRead()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 899
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/im/ImCache;->getImMessage(I)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v0

    .line 900
    .local v0, "message":Lcom/sec/internal/ims/im/ImMessage;
    if-nez v0, :cond_0

    .line 901
    return-void

    .line 903
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 904
    .local v1, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 905
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/sec/internal/ims/im/ImModule;->readMessages(Ljava/lang/String;Ljava/util/List;)V

    .line 907
    sget-object v2, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    invoke-virtual {v0, v2}, Lcom/sec/internal/ims/im/ImMessage;->updateNotificationStatus(Lcom/sec/internal/ims/im/NotificationStatus;)V

    .line 908
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 909
    .local v2, "uriString":Ljava/lang/String;
    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 910
    .local v3, "phoneNum":Ljava/lang/String;
    new-instance v5, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v5, v3}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 911
    .local v5, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v10, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v10

    .line 912
    :try_start_0
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 913
    invoke-virtual {v0}, Lcom/sec/internal/ims/im/ImMessage;->getContentType()Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAYED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v9, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 912
    move-object v7, p1

    invoke-virtual/range {v4 .. v9}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 917
    sget-object v4, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAYED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v6, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    invoke-virtual {p0, v0, v4, v6}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupMessageStateChanged(Lcom/sec/internal/ims/im/MessageBase;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 918
    monitor-exit v10

    .line 919
    return-void

    .line 918
    :catchall_0
    move-exception v4

    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4
.end method

.method public markUndeliveredMessagesAsProcessed(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1179
    .local p1, "msgIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : markUndeliveredMessagesAsProcessed()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1180
    invoke-static {}, Lcom/sec/internal/ims/im/ImCache;->getInstance()Lcom/sec/internal/ims/im/ImCache;

    move-result-object v0

    .line 1181
    .local v0, "cache":Lcom/sec/internal/ims/im/ImCache;
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1182
    .local v2, "msgId":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sec/internal/ims/im/ImCache;->getImMessage(I)Lcom/sec/internal/ims/im/ImMessage;

    move-result-object v3

    .line 1183
    .local v3, "message":Lcom/sec/internal/ims/im/ImMessage;
    if-nez v3, :cond_0

    .line 1184
    goto :goto_0

    .line 1186
    :cond_0
    sget-object v4, Lcom/sec/internal/ims/im/MessageBase$Status;->SENT:Lcom/sec/internal/ims/im/MessageBase$Status;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/im/ImMessage;->updateStatus(Lcom/sec/internal/ims/im/MessageBase$Status;)V

    .line 1187
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/sec/internal/ims/im/ImCache;->removeFromPendingList(I)V

    .line 1188
    .end local v2    # "msgId":Ljava/lang/String;
    .end local v3    # "message":Lcom/sec/internal/ims/im/ImMessage;
    goto :goto_0

    .line 1189
    :cond_1
    return-void
.end method

.method public notifyChangeForDelete()V
    .locals 3

    .line 925
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/gsma/services/rcs/chat/ChatLog$Message;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 926
    return-void
.end method

.method public notifyGroupChatDeleted(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 429
    .local p1, "chatIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyGroupChatDeleted"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 431
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_0

    .line 434
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    invoke-interface {v3, p1}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onDeleted(Ljava/util/List;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 437
    goto :goto_1

    .line 435
    :catch_0
    move-exception v3

    .line 436
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 432
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 439
    .end local v2    # "i":I
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 440
    .end local v1    # "N":I
    monitor-exit v0

    .line 441
    return-void

    .line 440
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public notifyGroupChatStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/chat/GroupChat$State;Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;)V
    .locals 7
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "state"    # Lcom/gsma/services/rcs/chat/GroupChat$State;
    .param p3, "reasonCode"    # Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 272
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyGroupChateStateChanged  chatId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", state = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    invoke-virtual {p2}, Lcom/gsma/services/rcs/chat/GroupChat$State;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",  reasonCode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    if-nez p3, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->name()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 277
    :try_start_0
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v1, p1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/tapi/service/api/GroupChatImpl;

    .line 278
    .local v1, "groupImpl":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    if-nez v1, :cond_1

    .line 279
    sget-object v2, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyMessageGroupDeliveryInfoChanged: Not group chat, drop out"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    monitor-exit v0

    return-void

    .line 283
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2

    .line 284
    .local v2, "N":I
    sget-object v3, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "notifyGroupChateStateChanged -- listener size: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1
    if-ge v3, v2, :cond_3

    .line 287
    if-nez p3, :cond_2

    .line 288
    :try_start_1
    sget-object v4, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v5, "notifyGroupChateStateChanged:  reasonCode is NULL "

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 290
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v4

    check-cast v4, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    .line 291
    invoke-virtual {p2}, Lcom/gsma/services/rcs/chat/GroupChat$State;->ordinal()I

    move-result v5

    .line 292
    invoke-virtual {p3}, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->ordinal()I

    move-result v6

    .line 290
    invoke-interface {v4, p1, v5, v6}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onStateChanged(Ljava/lang/String;II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 296
    :goto_2
    goto :goto_3

    .line 294
    :catch_0
    move-exception v4

    .line 295
    .local v4, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v4}, Landroid/os/RemoteException;->printStackTrace()V

    .line 285
    .end local v4    # "e":Landroid/os/RemoteException;
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 298
    .end local v3    # "i":I
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 299
    .end local v1    # "groupImpl":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    .end local v2    # "N":I
    monitor-exit v0

    .line 300
    return-void

    .line 299
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public notifyGroupMessageStateChanged(Lcom/sec/internal/ims/im/MessageBase;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V
    .locals 11
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "status"    # Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;
    .param p3, "reasonCode"    # Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 307
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyGroupMessageStateChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    .line 310
    .local v5, "msgId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v1

    .line 311
    .local v1, "chatId":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v4

    .line 313
    .local v4, "contentType":Ljava/lang/String;
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v2, v1}, Lcom/sec/internal/ims/im/ImModule;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v2

    move-object v8, v2

    .line 314
    .local v8, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v8, :cond_0

    invoke-virtual {v8}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v2

    if-nez v2, :cond_0

    .line 315
    sget-object v2, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyMessageGroupDeliveryInfoChanged: Not group chat, drop out"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    monitor-exit v0

    return-void

    .line 318
    :cond_0
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v9, v2

    .line 319
    .local v9, "N":I
    const/4 v2, 0x0

    move v10, v2

    .local v10, "i":I
    :goto_0
    if-ge v10, v9, :cond_1

    .line 321
    :try_start_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v10}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    .line 322
    invoke-virtual {p2}, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->ordinal()I

    move-result v6

    invoke-virtual {p3}, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->ordinal()I

    move-result v7

    .line 321
    move-object v3, v1

    invoke-interface/range {v2 .. v7}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onMessageStatusChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 325
    goto :goto_1

    .line 323
    :catch_0
    move-exception v2

    .line 324
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 319
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 327
    .end local v10    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 328
    .end local v1    # "chatId":Ljava/lang/String;
    .end local v4    # "contentType":Ljava/lang/String;
    .end local v5    # "msgId":Ljava/lang/String;
    .end local v8    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v9    # "N":I
    monitor-exit v0

    .line 329
    return-void

    .line 328
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public notifyGroupParticipantInfoChanged(Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 8
    .param p1, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 402
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "notifyGroupParticipantInfoChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 404
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getStatus()Lcom/sec/internal/ims/im/ImParticipant$Status;

    move-result-object v1

    .line 405
    .local v1, "status":Lcom/sec/internal/ims/im/ImParticipant$Status;
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    .line 406
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 407
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    invoke-direct {p0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->convertParticipantStatus(Lcom/sec/internal/ims/im/ImParticipant$Status;)Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;

    move-result-object v3

    .line 408
    .local v3, "participantStatus":Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    iget-object v4, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v4}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 409
    .local v4, "N":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_0
    if-ge v5, v4, :cond_0

    .line 411
    :try_start_1
    iget-object v6, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v6, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    .line 412
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImParticipant;->getChatId()Ljava/lang/String;

    move-result-object v7

    .line 411
    invoke-interface {v6, v7, v2, v3}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onParticipantStatusChanged(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 416
    goto :goto_1

    .line 414
    :catch_0
    move-exception v6

    .line 415
    .local v6, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v6}, Landroid/os/RemoteException;->printStackTrace()V

    .line 409
    .end local v6    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 418
    .end local v5    # "i":I
    :cond_0
    iget-object v5, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 419
    .end local v1    # "status":Lcom/sec/internal/ims/im/ImParticipant$Status;
    .end local v2    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v3    # "participantStatus":Lcom/gsma/services/rcs/chat/GroupChat$ParticipantStatus;
    .end local v4    # "N":I
    monitor-exit v0

    .line 420
    return-void

    .line 419
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public notifyMessageGroupDeliveryInfoChanged(Lcom/sec/internal/ims/im/ImMessage;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;)V
    .locals 16
    .param p1, "msg"    # Lcom/sec/internal/ims/im/ImMessage;
    .param p2, "status"    # Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;
    .param p3, "reasonCode"    # Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;

    .line 365
    move-object/from16 v1, p0

    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "notifyGroupDeliveryInfoChanged"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    iget-object v2, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 367
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImMessage;->getChatId()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    .line 368
    .local v10, "chatId":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-virtual {v0, v10}, Lcom/sec/internal/ims/im/ImModule;->getImSession(Ljava/lang/String;)Lcom/sec/internal/ims/im/ImSession;

    move-result-object v0

    move-object v11, v0

    .line 369
    .local v11, "session":Lcom/sec/internal/ims/im/ImSession;
    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 374
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImMessage;->getId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    .line 375
    .local v7, "msgId":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImMessage;->getContentType()Ljava/lang/String;

    move-result-object v6

    .line 376
    .local v6, "contentType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    move-object v12, v0

    .line 377
    .local v12, "remoteUri":Lcom/sec/ims/util/ImsUri;
    if-nez v12, :cond_1

    .line 378
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyGroupDeliveryInfoChanged remoteUri is null"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    monitor-exit v2

    return-void

    .line 382
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/sec/internal/ims/im/ImMessage;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    .line 383
    .local v13, "contact":Ljava/lang/String;
    new-instance v5, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-direct {v5, v13}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 384
    .local v5, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v14, v0

    .line 385
    .local v14, "N":I
    const/4 v0, 0x0

    move v15, v0

    .local v15, "i":I
    :goto_0
    if-ge v15, v14, :cond_2

    .line 387
    :try_start_1
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v15}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    .line 389
    invoke-virtual/range {p2 .. p2}, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;->ordinal()I

    move-result v8

    invoke-virtual/range {p3 .. p3}, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;->ordinal()I

    move-result v9

    .line 387
    move-object v4, v10

    invoke-interface/range {v3 .. v9}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onMessageGroupDeliveryInfoChanged(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;II)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 392
    goto :goto_1

    .line 390
    :catch_0
    move-exception v0

    .line 391
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 385
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 394
    .end local v15    # "i":I
    :cond_2
    iget-object v0, v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 395
    .end local v5    # "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    .end local v6    # "contentType":Ljava/lang/String;
    .end local v7    # "msgId":Ljava/lang/String;
    .end local v10    # "chatId":Ljava/lang/String;
    .end local v11    # "session":Lcom/sec/internal/ims/im/ImSession;
    .end local v12    # "remoteUri":Lcom/sec/ims/util/ImsUri;
    .end local v13    # "contact":Ljava/lang/String;
    .end local v14    # "N":I
    monitor-exit v2

    .line 396
    return-void

    .line 370
    .restart local v10    # "chatId":Ljava/lang/String;
    .restart local v11    # "session":Lcom/sec/internal/ims/im/ImSession;
    :cond_3
    :goto_2
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "notifyMessageGroupDeliveryInfoChanged: Not group chat, drop out"

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    monitor-exit v2

    return-void

    .line 395
    .end local v10    # "chatId":Ljava/lang/String;
    .end local v11    # "session":Lcom/sec/internal/ims/im/ImSession;
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method public notifyRegistrationEvent(ZLcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    .locals 4
    .param p1, "registered"    # Z
    .param p2, "code"    # Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;

    .line 250
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 251
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 254
    if-eqz p1, :cond_0

    .line 255
    :try_start_1
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceRegistered()V

    goto :goto_1

    .line 257
    :cond_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;

    invoke-interface {v3, p2}, Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;->onServiceUnregistered(Lcom/gsma/services/rcs/RcsServiceRegistration$ReasonCode;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 261
    :goto_1
    goto :goto_2

    .line 259
    :catch_0
    move-exception v3

    .line 260
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 252
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 263
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 264
    .end local v1    # "N":I
    monitor-exit v0

    .line 265
    return-void

    .line 264
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onAddParticipantsFailed(Ljava/lang/String;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 1466
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onAddParticipantsSucceeded(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1460
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onChangeGroupAliasFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 1519
    return-void
.end method

.method public onChangeGroupAliasSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "alias"    # Ljava/lang/String;

    .line 1514
    return-void
.end method

.method public onChangeGroupChatIconFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 1545
    return-void
.end method

.method public onChangeGroupChatIconSuccess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "icon_path"    # Ljava/lang/String;

    .line 1540
    return-void
.end method

.method public onChangeGroupChatLeaderFailed(Ljava/lang/String;Ljava/util/List;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 1509
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onChangeGroupChatLeaderSucceeded(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1503
    .local p2, "participants":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onChangeGroupChatSubjectFailed(Ljava/lang/String;Ljava/lang/String;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;

    .line 1530
    return-void
.end method

.method public onChangeGroupChatSubjectSucceeded(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subject"    # Ljava/lang/String;

    .line 1524
    return-void
.end method

.method public onChatClosed(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)V
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 624
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$SessionState;->CLOSED:Lcom/sec/internal/ims/im/ImSession$SessionState;

    invoke-virtual {p0, v0, p2, p3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->translateState(Lcom/sec/internal/ims/im/ImSession$SessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$State;

    move-result-object v0

    .line 625
    .local v0, "groupChatState":Lcom/gsma/services/rcs/chat/GroupChat$State;
    if-nez v0, :cond_0

    .line 626
    return-void

    .line 628
    :cond_0
    invoke-virtual {p0, p3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->translateReasonCode(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    move-result-object v1

    .line 629
    .local v1, "reasonCode":Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;
    invoke-virtual {p0, p1, v0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupChatStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/chat/GroupChat$State;Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;)V

    .line 630
    return-void
.end method

.method public onChatInvitationReceived(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 4
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 659
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : onChatInvitationReceived()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 663
    new-instance v0, Lcom/sec/internal/tapi/service/api/GroupChatImpl;

    invoke-direct {v0, p1}, Lcom/sec/internal/tapi/service/api/GroupChatImpl;-><init>(Lcom/sec/internal/ims/im/ImSession;)V

    .line 664
    .local v0, "sessionApi":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    invoke-static {v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->addGroupChatSession(Lcom/sec/internal/tapi/service/api/GroupChatImpl;)V

    .line 666
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.gsma.services.rcs.chat.action.NEW_GROUP_CHAT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 667
    .local v1, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getChatId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "chatId"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 668
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 672
    .end local v0    # "sessionApi":Lcom/sec/internal/tapi/service/api/GroupChatImpl;
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    .line 673
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "session.getParticipantsString().size() != 1"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    return-void

    .line 676
    :cond_1
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession;->getParticipantsString()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 679
    .local v0, "number":Ljava/lang/String;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mChatSessions:Ljava/util/Hashtable;

    invoke-virtual {v1, v0}, Ljava/util/Hashtable;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 680
    new-instance v1, Lcom/sec/internal/tapi/service/api/ChatImpl;

    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mImModule:Lcom/sec/internal/ims/im/ImModule;

    invoke-direct {v1, v0, p1, v2}, Lcom/sec/internal/tapi/service/api/ChatImpl;-><init>(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSession;Lcom/sec/internal/ims/im/ImModule;)V

    .line 681
    .local v1, "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    invoke-static {v0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->addChatSession(Ljava/lang/String;Lcom/sec/internal/tapi/service/api/ChatImpl;)V

    .line 683
    .end local v1    # "sessionApi":Lcom/sec/internal/tapi/service/api/ChatImpl;
    :cond_2
    return-void
.end method

.method public onChatSubjectUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImSubjectData;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "subjectData"    # Lcom/sec/internal/ims/im/ImSubjectData;

    .line 635
    return-void
.end method

.method public onChatUpdateState(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$SessionState;)V
    .locals 2
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;

    .line 613
    sget-object v0, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-virtual {p0, p3, p2, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->translateState(Lcom/sec/internal/ims/im/ImSession$SessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$State;

    move-result-object v0

    .line 614
    .local v0, "groupChatState":Lcom/gsma/services/rcs/chat/GroupChat$State;
    if-nez v0, :cond_0

    .line 615
    return-void

    .line 617
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    invoke-virtual {p0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->translateReasonCode(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    move-result-object v1

    .line 618
    .local v1, "reasonCode":Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;
    invoke-virtual {p0, p1, v0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupChatStateChanged(Ljava/lang/String;Lcom/gsma/services/rcs/chat/GroupChat$State;Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;)V

    .line 620
    return-void
.end method

.method public onComposingNotificationReceived(Ljava/lang/String;ZLcom/sec/ims/util/ImsUri;Ljava/lang/String;ZI)V
    .locals 4
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "isGroupChat"    # Z
    .param p3, "uri"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "userAlias"    # Ljava/lang/String;
    .param p5, "isTyping"    # Z
    .param p6, "interval"    # I

    .line 1435
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onComposingNotificationReceived"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1436
    const/4 v0, 0x0

    .line 1437
    .local v0, "contactId":Lcom/gsma/services/rcs/contact/ContactId;
    if-eqz p3, :cond_0

    .line 1438
    new-instance v1, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-virtual {p3}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 1441
    :cond_0
    if-eqz p2, :cond_2

    .line 1442
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v1

    .line 1443
    .local v1, "N":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    if-ge v2, v1, :cond_1

    .line 1445
    :try_start_0
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Lcom/gsma/services/rcs/chat/IGroupChatListener;

    invoke-interface {v3, p1, v0, p5}, Lcom/gsma/services/rcs/chat/IGroupChatListener;->onComposingEvent(Ljava/lang/String;Lcom/gsma/services/rcs/contact/ContactId;Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1449
    goto :goto_1

    .line 1447
    :catch_0
    move-exception v3

    .line 1448
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1443
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1451
    .end local v2    # "i":I
    :cond_1
    iget-object v2, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 1452
    .end local v1    # "N":I
    goto :goto_2

    .line 1453
    :cond_2
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {v1, v0, p5}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastComposingEvent(Lcom/gsma/services/rcs/contact/ContactId;Z)V

    .line 1455
    :goto_2
    return-void
.end method

.method public onCreateChatFailed(IILcom/sec/internal/ims/im/ImErrorReason;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "phoneId"    # I
    .param p2, "threadId"    # I
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .param p4, "requestMessageId"    # Ljava/lang/String;
    .param p5, "preferredLine"    # Ljava/lang/String;

    .line 608
    return-void
.end method

.method public onCreateChatSucceeded(Lcom/sec/internal/ims/im/ImSession;)V
    .locals 0
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 602
    return-void
.end method

.method public onGroupChatIconUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImIconData;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "iconData"    # Lcom/sec/internal/ims/im/ImIconData;

    .line 640
    return-void
.end method

.method public onGroupChatLeaderUpdated(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "leaderParticipant"    # Ljava/lang/String;

    .line 1640
    return-void
.end method

.method public onImdnNotificationReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/ims/util/ImsUri;Lcom/sec/internal/ims/im/NotificationStatus;Z)V
    .locals 9
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "remoteUri"    # Lcom/sec/ims/util/ImsUri;
    .param p3, "status"    # Lcom/sec/internal/ims/im/NotificationStatus;
    .param p4, "isGroupChat"    # Z

    .line 1600
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1601
    .local v0, "uriString":Ljava/lang/String;
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1602
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "start : onImdnNotificationReceived()"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DELIVERED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v1, p3, :cond_0

    .line 1604
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 1605
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DELIVERED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v6, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1604
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1608
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    sget-object v3, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;->DELIVERED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;

    sget-object v4, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;

    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyMessageGroupDeliveryInfoChanged(Lcom/sec/internal/ims/im/ImMessage;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;)V

    goto :goto_0

    .line 1613
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/NotificationStatus;->DISPLAYED:Lcom/sec/internal/ims/im/NotificationStatus;

    if-ne v1, p3, :cond_1

    .line 1614
    iget-object v3, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 1615
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->DISPLAYED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v8, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1614
    move-object v4, v2

    invoke-virtual/range {v3 .. v8}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1618
    move-object v1, p1

    check-cast v1, Lcom/sec/internal/ims/im/ImMessage;

    sget-object v3, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;->DISPLAYED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;

    sget-object v4, Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;

    invoke-virtual {p0, v1, v3, v4}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyMessageGroupDeliveryInfoChanged(Lcom/sec/internal/ims/im/ImMessage;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$Status;Lcom/gsma/services/rcs/groupdelivery/GroupDeliveryInfo$ReasonCode;)V

    .line 1624
    :cond_1
    :goto_0
    return-void
.end method

.method public onMessageReceived(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/ImSession;)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "session"    # Lcom/sec/internal/ims/im/ImSession;

    .line 1549
    invoke-virtual {p2}, Lcom/sec/internal/ims/im/ImSession;->isGroupChat()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1550
    invoke-virtual {p0, p1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->receiveGroupChatMessage(Lcom/sec/internal/ims/im/MessageBase;)V

    goto :goto_0

    .line 1556
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getRemoteUri()Lcom/sec/ims/util/ImsUri;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/ims/util/ImsUri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1557
    .local v0, "uriString":Ljava/lang/String;
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1558
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    .line 1559
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->RECEIVED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v6, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1558
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1561
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 1562
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v4

    .line 1561
    invoke-virtual {v1, v3, v4, v0}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageReceived(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1564
    .end local v0    # "uriString":Ljava/lang/String;
    .end local v2    # "contact":Lcom/gsma/services/rcs/contact/ContactId;
    :goto_0
    return-void
.end method

.method public onMessageRevokeTimerExpired(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 1635
    .local p2, "messageIds":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Integer;>;"
    return-void
.end method

.method public onMessageSendResponse(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1535
    return-void
.end method

.method public onMessageSendResponseFailed(Ljava/lang/String;ILcom/sec/ims/util/ImsUri;ILjava/lang/String;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "messageNumber"    # I
    .param p3, "preferredLine"    # Lcom/sec/ims/util/ImsUri;
    .param p4, "reasoncode"    # I
    .param p5, "requestMessageId"    # Ljava/lang/String;

    .line 1595
    return-void
.end method

.method public onMessageSendResponseTimeout(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 0
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 650
    return-void
.end method

.method public onMessageSendingFailed(Lcom/sec/internal/ims/im/MessageBase;Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;Lcom/sec/internal/ims/im/event/Result;)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;
    .param p2, "reason"    # Lcom/sec/internal/ims/im/strategy/IMnoStrategy$StrategyResponse;
    .param p3, "result"    # Lcom/sec/internal/ims/im/event/Result;

    .line 1580
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingFailed():"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1581
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1582
    .local v0, "uriString":Ljava/lang/String;
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1583
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v3

    .line 1584
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->FAILED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v6, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->FAILED_SEND:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1583
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1588
    sget-object v1, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->FAILED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v3, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->FAILED_SEND:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    invoke-virtual {p0, p1, v1, v3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupMessageStateChanged(Lcom/sec/internal/ims/im/MessageBase;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1589
    return-void
.end method

.method public onMessageSendingSucceeded(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 7
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 1568
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onMessageSendingSucceeded():"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1569
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->getRemoteUserByChatId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1570
    .local v0, "uriString":Ljava/lang/String;
    new-instance v2, Lcom/gsma/services/rcs/contact/ContactId;

    invoke-static {v0}, Lcom/sec/internal/tapi/service/utils/PhoneUtils;->extractNumberFromUri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/gsma/services/rcs/contact/ContactId;-><init>(Ljava/lang/String;)V

    .line 1571
    .local v2, "contact":Lcom/gsma/services/rcs/contact/ContactId;
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v3

    .line 1572
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENT:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v6, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    .line 1571
    invoke-virtual/range {v1 .. v6}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->broadcastMessageStatusChanged(Lcom/gsma/services/rcs/contact/ContactId;Ljava/lang/String;Ljava/lang/String;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1575
    sget-object v1, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;->SENT:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;

    sget-object v3, Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;

    invoke-virtual {p0, p1, v1, v3}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupMessageStateChanged(Lcom/sec/internal/ims/im/MessageBase;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$Status;Lcom/gsma/services/rcs/chat/ChatLog$Message$Content$ReasonCode;)V

    .line 1576
    return-void
.end method

.method public onParticipantAliasUpdated(Ljava/lang/String;Lcom/sec/internal/ims/im/ImParticipant;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p2, "participant"    # Lcom/sec/internal/ims/im/ImParticipant;

    .line 645
    return-void
.end method

.method public onParticipantsAdded(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1481
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1482
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {p0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupParticipantInfoChanged(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1483
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1484
    :cond_0
    return-void
.end method

.method public onParticipantsJoined(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1488
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1489
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {p0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupParticipantInfoChanged(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1490
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1491
    :cond_0
    return-void
.end method

.method public onParticipantsLeft(Lcom/sec/internal/ims/im/ImSession;Ljava/util/Collection;)V
    .locals 2
    .param p1, "session"    # Lcom/sec/internal/ims/im/ImSession;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sec/internal/ims/im/ImSession;",
            "Ljava/util/Collection<",
            "Lcom/sec/internal/ims/im/ImParticipant;",
            ">;)V"
        }
    .end annotation

    .line 1495
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/internal/ims/im/ImParticipant;>;"
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/ImParticipant;

    .line 1496
    .local v1, "p":Lcom/sec/internal/ims/im/ImParticipant;
    invoke-virtual {p0, v1}, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->notifyGroupParticipantInfoChanged(Lcom/sec/internal/ims/im/ImParticipant;)V

    .line 1497
    .end local v1    # "p":Lcom/sec/internal/ims/im/ImParticipant;
    goto :goto_0

    .line 1498
    :cond_0
    return-void
.end method

.method public onRemoveParticipantsFailed(Ljava/lang/String;Ljava/util/Collection;Lcom/sec/internal/ims/im/ImErrorReason;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .param p3, "reason"    # Lcom/sec/internal/ims/im/ImErrorReason;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;",
            "Lcom/sec/internal/ims/im/ImErrorReason;",
            ")V"
        }
    .end annotation

    .line 1477
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public onRemoveParticipantsSucceeded(Ljava/lang/String;Ljava/util/Collection;)V
    .locals 0
    .param p1, "chatId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Lcom/sec/ims/util/ImsUri;",
            ">;)V"
        }
    .end annotation

    .line 1471
    .local p2, "participants":Ljava/util/Collection;, "Ljava/util/Collection<Lcom/sec/ims/util/ImsUri;>;"
    return-void
.end method

.method public receiveGroupChatMessage(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 3
    .param p1, "msg"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 691
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : receiveGroupChatMessage()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 692
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.gsma.services.rcs.chat.action.NEW_GROUP_CHAT_MESSAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 693
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "messageId"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 694
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getContentType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mimeType"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 695
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 696
    return-void
.end method

.method public removeEventListener(Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/IRcsServiceRegistrationListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 235
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeEventListener"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mServiceListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 238
    monitor-exit v0

    .line 239
    return-void

    .line 238
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeGroupChatEventListener(Lcom/gsma/services/rcs/chat/IGroupChatListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/chat/IGroupChatListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sec/internal/tapi/service/api/ServerApiException;
        }
    .end annotation

    .line 872
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeGroupChatEventListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 873
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 874
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mGroupChatListeners:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 875
    monitor-exit v0

    .line 876
    return-void

    .line 875
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public removeOneToOneChatEventListener(Lcom/gsma/services/rcs/chat/IOneToOneChatListener;)V
    .locals 2
    .param p1, "listener"    # Lcom/gsma/services/rcs/chat/IOneToOneChatListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 843
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "start : removeOneToOneChatEventListener()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    iget-object v0, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 845
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->mOneToOneChatEventBroadcaster:Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;

    invoke-virtual {v1, p1}, Lcom/sec/internal/tapi/service/broadcaster/OneToOneChatEventBroadcaster;->removeOneToOneChatEventListener(Lcom/gsma/services/rcs/chat/IOneToOneChatListener;)V

    .line 846
    monitor-exit v0

    .line 847
    return-void

    .line 846
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setRespondToDisplayReports(Z)V
    .locals 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1112
    sget-object v0, Lcom/sec/internal/tapi/service/api/ChatServiceImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "start : setRespondToDisplayReports() enable:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1113
    invoke-static {}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->getInstance()Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;

    move-result-object v0

    .line 1114
    .local v0, "rcsSetting":Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;
    if-eqz v0, :cond_0

    .line 1115
    const-string v1, "ChatRespondToDisplayReports"

    invoke-virtual {v0, v1, p1}, Lcom/sec/internal/tapi/service/utils/RcsSettingsUtils;->writeBoolean(Ljava/lang/String;Z)V

    .line 1117
    :cond_0
    return-void
.end method

.method public translateReasonCode(Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;
    .locals 3
    .param p1, "closedReason"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 1353
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 1354
    .local v0, "reasonCode":Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImSession$ClosedReason:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    .line 1362
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->UNSPECIFIED:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    goto :goto_0

    .line 1359
    :cond_0
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->ABORTED_BY_USER:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 1360
    goto :goto_0

    .line 1356
    :cond_1
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;->ABORTED_BY_REMOTE:Lcom/gsma/services/rcs/chat/GroupChat$ReasonCode;

    .line 1357
    nop

    .line 1365
    :goto_0
    return-object v0
.end method

.method public translateState(Lcom/sec/internal/ims/im/ImSession$SessionState;Lcom/sec/internal/ims/im/ImDirection;Lcom/sec/internal/ims/im/ImSession$ClosedReason;)Lcom/gsma/services/rcs/chat/GroupChat$State;
    .locals 3
    .param p1, "state"    # Lcom/sec/internal/ims/im/ImSession$SessionState;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "closedReason"    # Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    .line 1323
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->INITIATING:Lcom/gsma/services/rcs/chat/GroupChat$State;

    .line 1324
    .local v0, "groupChatState":Lcom/gsma/services/rcs/chat/GroupChat$State;
    sget-object v1, Lcom/sec/internal/tapi/service/api/ChatServiceImpl$1;->$SwitchMap$com$sec$internal$ims$im$ImSession$SessionState:[I

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/ImSession$SessionState;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    .line 1347
    const/4 v0, 0x0

    goto :goto_0

    .line 1342
    :cond_0
    sget-object v1, Lcom/sec/internal/ims/im/ImSession$ClosedReason;->NONE:Lcom/sec/internal/ims/im/ImSession$ClosedReason;

    if-eq p3, v1, :cond_5

    .line 1343
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->ABORTED:Lcom/gsma/services/rcs/chat/GroupChat$State;

    goto :goto_0

    .line 1338
    :cond_1
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->STARTED:Lcom/gsma/services/rcs/chat/GroupChat$State;

    .line 1339
    goto :goto_0

    .line 1333
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v1, :cond_5

    .line 1334
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->ACCEPTING:Lcom/gsma/services/rcs/chat/GroupChat$State;

    goto :goto_0

    .line 1326
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->INCOMING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v1, :cond_4

    .line 1327
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->INVITED:Lcom/gsma/services/rcs/chat/GroupChat$State;

    goto :goto_0

    .line 1328
    :cond_4
    sget-object v1, Lcom/sec/internal/ims/im/ImDirection;->OUTGOING:Lcom/sec/internal/ims/im/ImDirection;

    if-ne p2, v1, :cond_5

    .line 1329
    sget-object v0, Lcom/gsma/services/rcs/chat/GroupChat$State;->INITIATING:Lcom/gsma/services/rcs/chat/GroupChat$State;

    .line 1349
    :cond_5
    :goto_0
    return-object v0
.end method
