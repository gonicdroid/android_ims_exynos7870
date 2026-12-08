.class Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;
.super Ljava/lang/Object;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "KeepAliveSender"
.end annotation


# static fields
.field private static final KEEPALIVE_INTERVAL:I = 0x7d0

.field private static final KEEPALIVE_INTERVAL_CMCC:I = 0x1f40


# instance fields
.field mIpAddr:Ljava/lang/String;

.field private volatile mIsRunning:Z

.field private final mLock:Ljava/lang/Object;

.field mPort:I

.field private mTask:Ljava/lang/Thread;

.field private mWakeLock:Landroid/os/PowerManager$WakeLock;

.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;


# direct methods
.method public constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Ljava/lang/String;I)V
    .locals 4
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "ipAddr"    # Ljava/lang/String;
    .param p3, "port"    # I

    .line 7923
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7917
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mLock:Ljava/lang/Object;

    .line 7919
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    .line 7920
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIsRunning:Z

    .line 7921
    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 7924
    iput-object p2, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIpAddr:Ljava/lang/String;

    .line 7925
    iput p3, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mPort:I

    .line 7926
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_0

    .line 7927
    iget-object v0, p1, Lcom/sec/internal/ims/volte2/ImsCallSession;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 7928
    .local v0, "pm":Landroid/os/PowerManager;
    const/4 v1, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "KeepAlive"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 7930
    .end local v0    # "pm":Landroid/os/PowerManager;
    :cond_0
    return-void
.end method

.method static synthetic access$15000(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    .line 7911
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$15100(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;

    .line 7911
    iget-boolean v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIsRunning:Z

    return v0
.end method

.method static synthetic access$15102(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;
    .param p1, "x1"    # Z

    .line 7911
    iput-boolean p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIsRunning:Z

    return p1
.end method


# virtual methods
.method public start()V
    .locals 3

    .line 7933
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeepAliveSender: start: "

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7935
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 7936
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeepAliveSender: start() - already running."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7937
    return-void

    .line 7940
    :cond_0
    const/4 v0, 0x0

    const-string/jumbo v1, "persist.sys.ims.blockvzwka"

    invoke-static {v1, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 7942
    .local v0, "isKeepAliveBlocked":Z
    if-eqz v0, :cond_1

    .line 7943
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeepAliveSender: blocked by system properties!"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7944
    return-void

    .line 7947
    :cond_1
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_2

    .line 7948
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 7949
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeepAliveSender: acquire WakeLock"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7952
    :cond_2
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIsRunning:Z

    .line 7954
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender$1;-><init>(Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    .line 8010
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 8011
    return-void
.end method

.method public stop()V
    .locals 3

    .line 8014
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 8015
    return-void

    .line 8018
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 8019
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 8020
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeepAliveSender: release WakeLock"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8023
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/ImsCallSession;->access$000(Lcom/sec/internal/ims/volte2/ImsCallSession;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "KeepAliveSender: stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8025
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 8026
    const/4 v1, 0x0

    :try_start_0
    iput-boolean v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mIsRunning:Z

    .line 8027
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8029
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 8032
    :try_start_1
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    const-wide/16 v1, 0x64

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 8035
    goto :goto_0

    .line 8033
    :catch_0
    move-exception v0

    .line 8034
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 8036
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$KeepAliveSender;->mTask:Ljava/lang/Thread;

    .line 8037
    return-void

    .line 8027
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
