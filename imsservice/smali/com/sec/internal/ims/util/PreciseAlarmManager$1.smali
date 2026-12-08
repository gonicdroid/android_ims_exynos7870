.class Lcom/sec/internal/ims/util/PreciseAlarmManager$1;
.super Ljava/lang/Object;
.source "PreciseAlarmManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/util/PreciseAlarmManager;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/util/PreciseAlarmManager;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/util/PreciseAlarmManager;

    .line 136
    iput-object p1, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 142
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v0, v0, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mTimers:Ljava/util/concurrent/PriorityBlockingQueue;

    monitor-enter v0

    .line 143
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v1, v1, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mTimers:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/PriorityBlockingQueue;->size()I

    move-result v1

    .line 144
    .local v1, "remaining":I
    if-lez v1, :cond_3

    .line 145
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 146
    .local v2, "current":J
    const/4 v4, 0x0

    .line 147
    .local v4, "remainingAfterRun":I
    iget-object v5, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v5, v5, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mTimers:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v5}, Ljava/util/concurrent/PriorityBlockingQueue;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 148
    .local v5, "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;>;"
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 149
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;

    .line 151
    .local v6, "msg":Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;
    if-eqz v6, :cond_1

    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$000(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)Landroid/os/Message;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$000(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v7

    if-nez v7, :cond_0

    goto :goto_2

    .line 157
    :cond_0
    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$100(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)J

    move-result-wide v7

    cmp-long v7, v7, v2

    if-gez v7, :cond_2

    .line 158
    const-string v7, "PreciseAlarmManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "expiring message "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$000(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)Landroid/os/Message;

    move-result-object v9

    iget v9, v9, Landroid/os/Message;->what:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " from "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$000(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)Landroid/os/Message;

    move-result-object v9

    invoke-virtual {v9}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " timeout="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$100(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 158
    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    iget-object v7, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v7, v7, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/16 v8, 0x2710

    invoke-virtual {v7, v8, v9}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 162
    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;->access$000(Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;)Landroid/os/Message;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/Message;->sendToTarget()V

    .line 163
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 164
    const-string v7, "PreciseAlarmManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "remaining timers "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v9, v9, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mTimers:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v9}, Ljava/util/concurrent/PriorityBlockingQueue;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 152
    :cond_1
    :goto_2
    const-string v7, "PreciseAlarmManager"

    const-string v8, "message is wrong do not handle"

    invoke-static {v7, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    invoke-interface {v5}, Ljava/util/Iterator;->remove()V

    .line 154
    goto/16 :goto_1

    .line 169
    .end local v6    # "msg":Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;
    :cond_2
    iget-object v6, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    iget-object v6, v6, Lcom/sec/internal/ims/util/PreciseAlarmManager;->mTimers:Ljava/util/concurrent/PriorityBlockingQueue;

    invoke-virtual {v6}, Ljava/util/concurrent/PriorityBlockingQueue;->size()I

    move-result v6

    move v4, v6

    .line 171
    if-eq v4, v1, :cond_3

    .line 172
    iget-object v6, p0, Lcom/sec/internal/ims/util/PreciseAlarmManager$1;->this$0:Lcom/sec/internal/ims/util/PreciseAlarmManager;

    invoke-static {v6}, Lcom/sec/internal/ims/util/PreciseAlarmManager;->access$200(Lcom/sec/internal/ims/util/PreciseAlarmManager;)V

    .line 175
    .end local v1    # "remaining":I
    .end local v2    # "current":J
    .end local v4    # "remainingAfterRun":I
    .end local v5    # "it":Ljava/util/Iterator;, "Ljava/util/Iterator<Lcom/sec/internal/ims/util/PreciseAlarmManager$DelayedMessage;>;"
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    const-wide/16 v0, 0xfa

    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 181
    :goto_3
    goto/16 :goto_0

    .line 179
    :catch_0
    move-exception v0

    .line 180
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    goto :goto_3

    .line 175
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
