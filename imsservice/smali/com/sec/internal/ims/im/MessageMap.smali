.class public Lcom/sec/internal/ims/im/MessageMap;
.super Ljava/lang/Object;
.source "MessageMap.java"


# instance fields
.field private final mChatIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mChatImdnIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            ">;",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end field

.field private final mImdnIdMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/sec/internal/ims/im/ImDirection;",
            ">;",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mImdnIdMap:Ljava/util/Map;

    .line 14
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatIdMap:Ljava/util/Map;

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatImdnIdMap:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$put$0(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .param p0, "k"    # Ljava/lang/String;

    .line 97
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$put$1(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .param p0, "k"    # Ljava/lang/String;

    .line 102
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    return-object v0
.end method


# virtual methods
.method public containsKey(I)Z
    .locals 3
    .param p1, "id"    # I

    .line 19
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 20
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 21
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public get(I)Lcom/sec/internal/ims/im/MessageBase;
    .locals 4
    .param p1, "id"    # I

    .line 25
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 26
    const/4 v1, 0x0

    .line 27
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    if-ltz p1, :cond_0

    .line 28
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/im/MessageBase;

    move-object v1, v2

    .line 30
    :cond_0
    monitor-exit v0

    return-object v1

    .line 31
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public get(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 4
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;

    .line 35
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 36
    const/4 v1, 0x0

    .line 37
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz p2, :cond_0

    .line 38
    new-instance v2, Landroid/util/Pair;

    invoke-direct {v2, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 39
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    iget-object v3, p0, Lcom/sec/internal/ims/im/MessageMap;->mImdnIdMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/sec/internal/ims/im/MessageBase;

    move-object v1, v3

    .line 41
    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    :cond_0
    monitor-exit v0

    return-object v1

    .line 42
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public get(Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;Ljava/lang/String;)Lcom/sec/internal/ims/im/MessageBase;
    .locals 5
    .param p1, "imdnId"    # Ljava/lang/String;
    .param p2, "direction"    # Lcom/sec/internal/ims/im/ImDirection;
    .param p3, "chatId"    # Ljava/lang/String;

    .line 46
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 47
    const/4 v1, 0x0

    .line 48
    .local v1, "message":Lcom/sec/internal/ims/im/MessageBase;
    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    if-eqz p2, :cond_0

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 49
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatImdnIdMap:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 50
    .local v2, "map":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    if-eqz v2, :cond_0

    .line 51
    new-instance v3, Landroid/util/Pair;

    invoke-direct {v3, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 52
    .local v3, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sec/internal/ims/im/MessageBase;

    move-object v1, v4

    .line 55
    .end local v2    # "map":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    .end local v3    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    :cond_0
    monitor-exit v0

    return-object v1

    .line 56
    .end local v1    # "message":Lcom/sec/internal/ims/im/MessageBase;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAll()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sec/internal/ims/im/MessageBase;",
            ">;"
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 61
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 62
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAll(Ljava/lang/String;)Ljava/util/List;
    .locals 4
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

    .line 66
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 67
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 68
    .local v1, "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 69
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatIdMap:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 70
    .local v2, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    if-eqz v2, :cond_0

    .line 71
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 74
    .end local v2    # "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_0
    monitor-exit v0

    return-object v1

    .line 75
    .end local v1    # "messages":Ljava/util/List;, "Ljava/util/List<Lcom/sec/internal/ims/im/MessageBase;>;"
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public put(Lcom/sec/internal/ims/im/MessageBase;)V
    .locals 5
    .param p1, "m"    # Lcom/sec/internal/ims/im/MessageBase;

    .line 79
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 80
    if-eqz p1, :cond_4

    .line 81
    :try_start_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v1

    if-lez v1, :cond_0

    .line 82
    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_0
    const/4 v1, 0x0

    .line 86
    .local v1, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 87
    new-instance v2, Landroid/util/Pair;

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v1, v2

    .line 90
    :cond_1
    if-eqz v1, :cond_2

    .line 91
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mImdnIdMap:Ljava/util/Map;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :cond_2
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 95
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v2

    if-lez v2, :cond_3

    .line 96
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatIdMap:Ljava/util/Map;

    .line 97
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$o-pLOZFsQIEiJBB-pRjAbLAq7HY;

    .line 96
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 98
    .local v2, "idMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .end local v2    # "idMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_3
    if-eqz v1, :cond_4

    .line 101
    iget-object v2, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatImdnIdMap:Ljava/util/Map;

    .line 102
    invoke-virtual {p1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$yK-xbS-j2RqSLlopUiuMhlm5F_o;->INSTANCE:Lcom/sec/internal/ims/im/-$$Lambda$MessageMap$yK-xbS-j2RqSLlopUiuMhlm5F_o;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 103
    .local v2, "imdnIdMap":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .end local v1    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    .end local v2    # "imdnIdMap":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_4
    monitor-exit v0

    .line 108
    return-void

    .line 107
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public remove(I)V
    .locals 6
    .param p1, "id"    # I

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    monitor-enter v0

    .line 112
    if-lez p1, :cond_3

    .line 113
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/im/MessageMap;->mIdMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sec/internal/ims/im/MessageBase;

    .line 114
    .local v1, "m":Lcom/sec/internal/ims/im/MessageBase;
    if-eqz v1, :cond_3

    .line 115
    const/4 v2, 0x0

    .line 116
    .local v2, "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 117
    new-instance v3, Landroid/util/Pair;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getImdnId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getDirection()Lcom/sec/internal/ims/im/ImDirection;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v3

    .line 120
    :cond_0
    if-eqz v2, :cond_1

    .line 121
    iget-object v3, p0, Lcom/sec/internal/ims/im/MessageMap;->mImdnIdMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_1
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 125
    iget-object v3, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatIdMap:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 126
    .local v3, "idMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    if-eqz v3, :cond_2

    .line 127
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_2
    iget-object v4, p0, Lcom/sec/internal/ims/im/MessageMap;->mChatImdnIdMap:Ljava/util/Map;

    .line 130
    invoke-virtual {v1}, Lcom/sec/internal/ims/im/MessageBase;->getChatId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 131
    .local v4, "imdnIdMap":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    if-eqz v4, :cond_3

    .line 132
    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .end local v1    # "m":Lcom/sec/internal/ims/im/MessageBase;
    .end local v2    # "pair":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;"
    .end local v3    # "idMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Lcom/sec/internal/ims/im/MessageBase;>;"
    .end local v4    # "imdnIdMap":Ljava/util/Map;, "Ljava/util/Map<Landroid/util/Pair<Ljava/lang/String;Lcom/sec/internal/ims/im/ImDirection;>;Lcom/sec/internal/ims/im/MessageBase;>;"
    :cond_3
    monitor-exit v0

    .line 138
    return-void

    .line 137
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
