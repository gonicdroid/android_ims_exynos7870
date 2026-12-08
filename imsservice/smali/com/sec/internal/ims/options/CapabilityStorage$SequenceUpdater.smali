.class Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;
.super Ljava/lang/Object;
.source "CapabilityStorage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/options/CapabilityStorage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SequenceUpdater"
.end annotation


# instance fields
.field operationList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

.field timeout:Z


# direct methods
.method private constructor <init>(Lcom/sec/internal/ims/options/CapabilityStorage;)V
    .locals 0

    .line 1125
    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1126
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->timeout:Z

    .line 1127
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sec/internal/ims/options/CapabilityStorage;Lcom/sec/internal/ims/options/CapabilityStorage$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/sec/internal/ims/options/CapabilityStorage;
    .param p2, "x1"    # Lcom/sec/internal/ims/options/CapabilityStorage$1;

    .line 1125
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;-><init>(Lcom/sec/internal/ims/options/CapabilityStorage;)V

    return-void
.end method


# virtual methods
.method public tryApplybatch()V
    .locals 6

    .line 1138
    const-string v0, ", size = "

    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x64

    if-ge v1, v2, :cond_0

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->timeout:Z

    if-eqz v1, :cond_1

    .line 1139
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "tryApplybatch: try size = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CapabilityStorage"

    invoke-static {v2, v1}, Lcom/sec/internal/ims/util/IMSLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1140
    const v1, 0x12040003

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "N,"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .line 1142
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "@"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "com.android.contacts"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1143
    .local v1, "authority":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "tryApplybatch: authority = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/sec/internal/ims/util/IMSLog;->s(Ljava/lang/String;Ljava/lang/String;)V

    .line 1144
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$200(Lcom/sec/internal/ims/options/CapabilityStorage;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentResolver;->applyBatch(Ljava/lang/String;Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Landroid/content/OperationApplicationException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1163
    nop

    .end local v1    # "authority":Ljava/lang/String;
    goto/16 :goto_1

    .line 1159
    :catch_0
    move-exception v1

    .line 1160
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 1161
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$300(Lcom/sec/internal/ims/options/CapabilityStorage;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IllegalArgumentException in tryApplybatch userId = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1162
    const v0, 0x12040001

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    goto :goto_1

    .line 1155
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_1
    move-exception v1

    .line 1156
    .local v1, "e":Ljava/lang/SecurityException;
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    .line 1157
    iget-object v2, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v2}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$300(Lcom/sec/internal/ims/options/CapabilityStorage;)Lcom/sec/internal/ims/util/SimpleEventLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SecurityException in tryApplybatch userId = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v5}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/sec/internal/ims/util/SimpleEventLog;->logAndAdd(Ljava/lang/String;)V

    .line 1158
    const/high16 v0, 0x12040000

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->this$0:Lcom/sec/internal/ims/options/CapabilityStorage;

    invoke-static {v3}, Lcom/sec/internal/ims/options/CapabilityStorage;->access$100(Lcom/sec/internal/ims/options/CapabilityStorage;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/sec/internal/ims/util/IMSLog;->c(ILjava/lang/String;)V

    .end local v1    # "e":Ljava/lang/SecurityException;
    goto :goto_0

    .line 1152
    :catch_2
    move-exception v0

    .line 1154
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/IllegalStateException;
    goto :goto_0

    .line 1149
    :catch_3
    move-exception v0

    .line 1151
    .local v0, "e":Landroid/content/OperationApplicationException;
    invoke-virtual {v0}, Landroid/content/OperationApplicationException;->printStackTrace()V

    .end local v0    # "e":Landroid/content/OperationApplicationException;
    goto :goto_0

    .line 1146
    :catch_4
    move-exception v0

    .line 1148
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    .line 1163
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    nop

    .line 1164
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1165
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->timeout:Z

    .line 1167
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 1168
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater$1;-><init>(Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1180
    :cond_2
    return-void
.end method

.method public tryPut(Landroid/content/ContentProviderOperation;)V
    .locals 2
    .param p1, "op"    # Landroid/content/ContentProviderOperation;

    .line 1131
    iget-object v0, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    monitor-enter v0

    .line 1132
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->operationList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1133
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1134
    invoke-virtual {p0}, Lcom/sec/internal/ims/options/CapabilityStorage$SequenceUpdater;->tryApplybatch()V

    .line 1135
    return-void

    .line 1133
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
