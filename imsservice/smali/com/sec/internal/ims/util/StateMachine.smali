.class public Lcom/sec/internal/ims/util/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/util/StateMachine$SmHandler;,
        Lcom/sec/internal/ims/util/StateMachine$LogRecords;,
        Lcom/sec/internal/ims/util/StateMachine$LogRec;
    }
.end annotation


# static fields
.field public static final HANDLED:Z = true

.field public static final NOT_HANDLED:Z = false

.field private static final SM_INIT_CMD:I = -0x2

.field private static final SM_QUIT_CMD:I = -0x1


# instance fields
.field private mName:Ljava/lang/String;

.field private mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

.field private mSmThread:Landroid/os/HandlerThread;


# direct methods
.method protected constructor <init>(Ljava/lang/String;Landroid/os/Handler;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 1253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1254
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/sec/internal/ims/util/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    .line 1255
    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Landroid/os/Looper;)V
    .locals 0
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 1244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1245
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    .line 1246
    return-void
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/util/StateMachine;)Landroid/os/HandlerThread;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine;

    .line 417
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object v0
.end method

.method static synthetic access$402(Lcom/sec/internal/ims/util/StateMachine;Landroid/os/HandlerThread;)Landroid/os/HandlerThread;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine;
    .param p1, "x1"    # Landroid/os/HandlerThread;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object p1
.end method

.method static synthetic access$502(Lcom/sec/internal/ims/util/StateMachine;Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/util/StateMachine;
    .param p1, "x1"    # Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 417
    iput-object p1, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    return-object p1
.end method

.method private initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V
    .locals 2
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 1235
    iput-object p1, p0, Lcom/sec/internal/ims/util/StateMachine;->mName:Ljava/lang/String;

    .line 1236
    new-instance v0, Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Lcom/sec/internal/ims/util/StateMachine;Lcom/sec/internal/ims/util/StateMachine$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1237
    return-void
.end method


# virtual methods
.method protected final addState(Lcom/sec/internal/ims/util/State;)V
    .locals 2
    .param p1, "state"    # Lcom/sec/internal/ims/util/State;

    .line 1290
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$800(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1291
    return-void
.end method

.method protected final addState(Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)V
    .locals 1
    .param p1, "state"    # Lcom/sec/internal/ims/util/State;
    .param p2, "parent"    # Lcom/sec/internal/ims/util/State;

    .line 1281
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$800(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/State;Lcom/sec/internal/ims/util/State;)Lcom/sec/internal/ims/util/StateMachine$SmHandler$StateInfo;

    .line 1282
    return-void
.end method

.method protected final deferMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 1341
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1200(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Landroid/os/Message;)V

    .line 1342
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 5
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1746
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1747
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " total records="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine;->getLogRecCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1748
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine;->getLogRecSize()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1749
    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/StateMachine;->getLogRec(I)Lcom/sec/internal/ims/util/StateMachine$LogRec;

    move-result-object v1

    .line 1751
    .local v1, "rec":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    const-string v2, "NULL"

    .line 1752
    .local v2, "value":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 1753
    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRec;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1756
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " rec["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "]: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1757
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    .line 1748
    .end local v1    # "rec":Lcom/sec/internal/ims/util/StateMachine$LogRec;
    .end local v2    # "value":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1761
    .end local v0    # "i":I
    :cond_1
    invoke-virtual {p0}, Lcom/sec/internal/ims/util/StateMachine;->getCurrentState()Lcom/sec/internal/ims/util/IState;

    move-result-object v0

    .line 1762
    .local v0, "state":Lcom/sec/internal/ims/util/IState;
    if-eqz v0, :cond_2

    .line 1763
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "curState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lcom/sec/internal/ims/util/IState;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1765
    :cond_2
    return-void
.end method

.method protected final getCurrentState()Lcom/sec/internal/ims/util/IState;
    .locals 2

    .line 1308
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1309
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 1310
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1000(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/IState;

    move-result-object v1

    return-object v1
.end method

.method public final getHandler()Landroid/os/Handler;
    .locals 1

    .line 1443
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    return-object v0
.end method

.method public final getLogRec(I)Lcom/sec/internal/ims/util/StateMachine$LogRec;
    .locals 2
    .param p1, "index"    # I

    .line 1409
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1410
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 1411
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1400(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->get(I)Lcom/sec/internal/ims/util/StateMachine$LogRec;

    move-result-object v1

    return-object v1
.end method

.method public final getLogRecCount()I
    .locals 2

    .line 1399
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1400
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return v1

    .line 1401
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1400(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->count()I

    move-result v1

    return v1
.end method

.method public final getLogRecSize()I
    .locals 2

    .line 1389
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1390
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return v1

    .line 1391
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1400(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Lcom/sec/internal/ims/util/StateMachine$LogRecords;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sec/internal/ims/util/StateMachine$LogRecords;->size()I

    move-result v1

    return v1
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 1429
    const-string v0, ""

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 1381
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mName:Ljava/lang/String;

    return-object v0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .locals 1
    .param p1, "what"    # I

    .line 1436
    const/4 v0, 0x0

    return-object v0
.end method

.method protected haltedProcessMessage(Landroid/os/Message;)V
    .locals 0
    .param p1, "msg"    # Landroid/os/Message;

    .line 1358
    return-void
.end method

.method protected final hasMessages(I)Z
    .locals 2
    .param p1, "what"    # I

    .line 1730
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1731
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    const/4 v1, 0x0

    return v1

    .line 1733
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->hasMessages(I)Z

    move-result v1

    return v1
.end method

.method protected log(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1783
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1784
    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1792
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    return-void
.end method

.method public final obtainMessage(I)Landroid/os/Message;
    .locals 1
    .param p1, "what"    # I

    .line 1458
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public final obtainMessage(II)Landroid/os/Message;
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I

    .line 1493
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public final obtainMessage(III)Landroid/os/Message;
    .locals 1
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I

    .line 1511
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1, p2, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public final obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    .locals 1
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "obj"    # Ljava/lang/Object;

    .line 1530
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method public final obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    .locals 1
    .param p1, "what"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 1475
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    return-object v0
.end method

.method protected onHalting()V
    .locals 0

    .line 1366
    return-void
.end method

.method protected onPostHandleMessage(Landroid/os/Message;)V
    .locals 0
    .param p1, "msg"    # Landroid/os/Message;

    .line 1272
    return-void
.end method

.method protected onPreHandleMessage(Landroid/os/Message;)V
    .locals 0
    .param p1, "msg"    # Landroid/os/Message;

    .line 1263
    return-void
.end method

.method protected onQuitting()V
    .locals 0

    .line 1375
    return-void
.end method

.method protected final quit()V
    .locals 1

    .line 1707
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1708
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1710
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1500(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)V

    .line 1711
    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 1418
    const/4 v0, 0x1

    return v0
.end method

.method protected final removeMessages(I)V
    .locals 1
    .param p1, "what"    # I

    .line 1696
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1697
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1699
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->removeMessages(I)V

    .line 1700
    return-void
.end method

.method public final sendMessage(I)V
    .locals 2
    .param p1, "what"    # I

    .line 1540
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1541
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1543
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1544
    return-void
.end method

.method public final sendMessage(II)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I

    .line 1566
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1567
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1569
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1570
    return-void
.end method

.method public final sendMessage(III)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I

    .line 1579
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1580
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1582
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1583
    return-void
.end method

.method public final sendMessage(IIILjava/lang/Object;)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "obj"    # Ljava/lang/Object;

    .line 1592
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1593
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1595
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1596
    return-void
.end method

.method public final sendMessage(ILjava/lang/Object;)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "obj"    # Ljava/lang/Object;

    .line 1553
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1554
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1556
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1557
    return-void
.end method

.method public final sendMessage(Landroid/os/Message;)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;

    .line 1605
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1606
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1608
    :cond_0
    invoke-virtual {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessage(Landroid/os/Message;)Z

    .line 1609
    return-void
.end method

.method public final sendMessageDelayed(IIIJ)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "delayMillis"    # J

    .line 1657
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1658
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1660
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p4, p5}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1661
    return-void
.end method

.method public final sendMessageDelayed(IIILjava/lang/Object;J)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "arg2"    # I
    .param p4, "obj"    # Ljava/lang/Object;
    .param p5, "delayMillis"    # J

    .line 1671
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1672
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1674
    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p5, p6}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1675
    return-void
.end method

.method public final sendMessageDelayed(IIJ)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "arg1"    # I
    .param p3, "delayMillis"    # J

    .line 1644
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1645
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1647
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p3, p4}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1648
    return-void
.end method

.method public final sendMessageDelayed(IJ)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "delayMillis"    # J

    .line 1618
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1619
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1621
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p2, p3}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1622
    return-void
.end method

.method public final sendMessageDelayed(ILjava/lang/Object;J)V
    .locals 2
    .param p1, "what"    # I
    .param p2, "obj"    # Ljava/lang/Object;
    .param p3, "delayMillis"    # J

    .line 1631
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1632
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1634
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sec/internal/ims/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1, p3, p4}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1635
    return-void
.end method

.method public final sendMessageDelayed(Landroid/os/Message;J)V
    .locals 1
    .param p1, "msg"    # Landroid/os/Message;
    .param p2, "delayMillis"    # J

    .line 1684
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1685
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1687
    :cond_0
    invoke-virtual {v0, p1, p2, p3}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1688
    return-void
.end method

.method protected final setInitialState(Lcom/sec/internal/ims/util/State;)V
    .locals 1
    .param p1, "initialState"    # Lcom/sec/internal/ims/util/State;

    .line 1300
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$900(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/State;)V

    .line 1301
    return-void
.end method

.method public start()V
    .locals 1

    .line 1718
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    .line 1719
    .local v0, "smh":Lcom/sec/internal/ims/util/StateMachine$SmHandler;
    if-nez v0, :cond_0

    return-void

    .line 1722
    :cond_0
    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1600(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)V

    .line 1723
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1769
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1770
    .local v0, "sr":Ljava/io/StringWriter;
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 1771
    .local v1, "pr":Ljava/io/PrintWriter;
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1, v2}, Lcom/sec/internal/ims/util/StateMachine;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1772
    invoke-virtual {v1}, Ljava/io/PrintWriter;->flush()V

    .line 1773
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 1774
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method protected final transitionTo(Lcom/sec/internal/ims/util/IState;)V
    .locals 1
    .param p1, "destState"    # Lcom/sec/internal/ims/util/IState;

    .line 1328
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0, p1}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1100(Lcom/sec/internal/ims/util/StateMachine$SmHandler;Lcom/sec/internal/ims/util/IState;)V

    .line 1329
    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .locals 2
    .param p1, "msg"    # Landroid/os/Message;

    .line 1350
    iget-object v0, p0, Lcom/sec/internal/ims/util/StateMachine;->mSmHandler:Lcom/sec/internal/ims/util/StateMachine$SmHandler;

    invoke-static {v0}, Lcom/sec/internal/ims/util/StateMachine$SmHandler;->access$1300(Lcom/sec/internal/ims/util/StateMachine$SmHandler;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " - unhandledMessage: msg.what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/util/StateMachine;->loge(Ljava/lang/String;)V

    .line 1351
    :cond_0
    return-void
.end method
