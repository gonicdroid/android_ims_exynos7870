.class public Lcom/sec/internal/ims/util/SimpleEventLog;
.super Ljava/lang/Object;
.source "SimpleEventLog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;
    }
.end annotation


# static fields
.field public static final EVENT_LOG:Ljava/lang/String; = "eventlog"

.field private static final sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal<",
            "Ljava/text/SimpleDateFormat;",
            ">;"
        }
    .end annotation
.end field

.field private static spLogComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private CUTOFF_LINE:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private final mEventLog:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mName:Ljava/lang/String;

.field private mSize:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    new-instance v0, Lcom/sec/internal/ims/util/SimpleEventLog$1;

    invoke-direct {v0}, Lcom/sec/internal/ims/util/SimpleEventLog$1;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    .line 83
    sget-object v0, Lcom/sec/internal/ims/util/-$$Lambda$SimpleEventLog$p-H1fwoTBQFRPTPpsnVk17HhT4Q;->INSTANCE:Lcom/sec/internal/ims/util/-$$Lambda$SimpleEventLog$p-H1fwoTBQFRPTPpsnVk17HhT4Q;

    sput-object v0, Lcom/sec/internal/ims/util/SimpleEventLog;->spLogComparator:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "size"    # I

    .line 45
    invoke-direct {p0, p2, p3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Ljava/lang/String;I)V

    .line 46
    iput-object p1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mContext:Landroid/content/Context;

    .line 48
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 49
    const/4 v1, -0x1

    iget-object v2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const-string v4, "eventlog"

    invoke-static {v1, v0, v4, v2, v3}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getStringSet(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 52
    .local v0, "spLogs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 53
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    .line 54
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    sget-object v2, Lcom/sec/internal/ims/util/SimpleEventLog;->spLogComparator:Ljava/util/Comparator;

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 57
    .end local v0    # "spLogs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "size"    # I
    .param p4, "needCutOff"    # Z

    .line 60
    invoke-direct {p0, p1, p2, p3}, Lcom/sec/internal/ims/util/SimpleEventLog;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    .line 62
    if-eqz p4, :cond_0

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->CUTOFF_LINE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (pid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 65
    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "size"    # I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    .line 36
    const-string v0, "> Service Up"

    iput-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->CUTOFF_LINE:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    .line 41
    iput p2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mSize:I

    .line 42
    return-void
.end method

.method public static dumpSpLog(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "className"    # Ljava/lang/String;

    .line 182
    if-eqz p0, :cond_1

    .line 183
    const/4 v0, -0x1

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "eventlog"

    invoke-static {v0, p0, v2, p1, v1}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->getStringSet(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    .line 185
    .local v0, "spLogs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 186
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    .line 187
    .local v1, "sortedSpLogs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    sget-object v2, Lcom/sec/internal/ims/util/SimpleEventLog;->spLogComparator:Ljava/util/Comparator;

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 189
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Dump of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 191
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 192
    .local v3, "log":Ljava/lang/String;
    invoke-static {p1, v3}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    .end local v3    # "log":Ljava/lang/String;
    goto :goto_0

    .line 194
    :cond_0
    invoke-static {p1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 197
    .end local v0    # "spLogs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local v1    # "sortedSpLogs":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_1
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4
    .param p0, "s"    # Ljava/lang/String;
    .param p1, "t1"    # Ljava/lang/String;

    .line 86
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/text/SimpleDateFormat;

    sget-object v2, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;->getFormatLength()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 89
    .local v1, "d1":Ljava/util/Date;
    goto :goto_0

    .line 87
    .end local v1    # "d1":Ljava/util/Date;
    :catch_0
    move-exception v1

    .line 88
    .local v1, "ignored":Ljava/lang/Exception;
    const/4 v1, 0x0

    .line 93
    .local v1, "d1":Ljava/util/Date;
    :goto_0
    :try_start_1
    sget-object v2, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    invoke-virtual {v2}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/text/SimpleDateFormat;

    sget-object v3, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;->getFormatLength()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 96
    .local v2, "d2":Ljava/util/Date;
    goto :goto_1

    .line 94
    .end local v2    # "d2":Ljava/util/Date;
    :catch_1
    move-exception v2

    .line 95
    .local v2, "ignored":Ljava/lang/Exception;
    const/4 v2, 0x0

    .line 98
    .local v2, "d2":Ljava/util/Date;
    :goto_1
    if-ne v1, v2, :cond_0

    .line 99
    return v0

    .line 101
    :cond_0
    if-nez v1, :cond_1

    .line 102
    const/4 v0, 0x1

    return v0

    .line 104
    :cond_1
    if-nez v2, :cond_2

    .line 105
    const/4 v0, -0x1

    return v0

    .line 107
    :cond_2
    invoke-virtual {v1, v2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public add(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "log"    # Ljava/lang/String;

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 131
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "slot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 132
    monitor-exit v0

    .line 133
    return-void

    .line 132
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public add(Ljava/lang/String;)V
    .locals 7
    .param p1, "log"    # Ljava/lang/String;

    .line 111
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 112
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/sec/internal/ims/util/SimpleEventLog;->sSafeSdf:Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/SimpleEventLog$SdfThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/text/SimpleDateFormat;

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 114
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    iget v2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mSize:I

    if-le v1, v2, :cond_0

    .line 115
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_0

    .line 118
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 120
    const/4 v1, -0x1

    :try_start_1
    iget-object v2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mContext:Landroid/content/Context;

    const-string v3, "eventlog"

    iget-object v4, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    new-instance v5, Ljava/util/HashSet;

    iget-object v6, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-direct {v5, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/sec/internal/ims/util/ImsSharedPrefHelper;->save(ILandroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 124
    goto :goto_1

    .line 122
    :catch_0
    move-exception v1

    .line 123
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    :try_start_2
    monitor-exit v0

    return-void

    .line 126
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :cond_1
    :goto_1
    monitor-exit v0

    .line 127
    return-void

    .line 126
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public dump()V
    .locals 4

    .line 160
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 161
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EventLog("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "):"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->increaseIndent(Ljava/lang/String;)V

    .line 163
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 164
    .local v2, "log":Ljava/lang/String;
    iget-object v3, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/util/IMSLog;->dump(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    .end local v2    # "log":Ljava/lang/String;
    goto :goto_0

    .line 166
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/util/IMSLog;->decreaseIndent(Ljava/lang/String;)V

    .line 167
    monitor-exit v0

    .line 168
    return-void

    .line 167
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public dump(Lcom/sec/internal/ims/util/IndentingPrintWriter;)V
    .locals 3
    .param p1, "pw"    # Lcom/sec/internal/ims/util/IndentingPrintWriter;

    .line 149
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 150
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\nDump of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->increaseIndent()V

    .line 152
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 153
    .local v2, "log":Ljava/lang/String;
    invoke-virtual {p1, v2}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 154
    .end local v2    # "log":Ljava/lang/String;
    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p1}, Lcom/sec/internal/ims/util/IndentingPrintWriter;->decreaseIndent()V

    .line 156
    monitor-exit v0

    .line 157
    return-void

    .line 156
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public dumpToString()Ljava/lang/String;
    .locals 5

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 172
    .local v0, "eventHistory":Ljava/lang/StringBuilder;
    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v1

    .line 174
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 175
    .local v3, "history":Ljava/lang/String;
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\r\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    nop

    .end local v3    # "history":Ljava/lang/String;
    goto :goto_0

    .line 177
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 177
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public logAndAdd(ILjava/lang/String;)V
    .locals 3
    .param p1, "phoneId"    # I
    .param p2, "log"    # Ljava/lang/String;

    .line 143
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 144
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "slot["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 145
    monitor-exit v0

    .line 146
    return-void

    .line 145
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public logAndAdd(Ljava/lang/String;)V
    .locals 2
    .param p1, "log"    # Ljava/lang/String;

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mEventLog:Ljava/util/LinkedList;

    monitor-enter v0

    .line 137
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/SimpleEventLog;->mName:Ljava/lang/String;

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/SimpleEventLog;->add(Ljava/lang/String;)V

    .line 139
    monitor-exit v0

    .line 140
    return-void

    .line 139
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
