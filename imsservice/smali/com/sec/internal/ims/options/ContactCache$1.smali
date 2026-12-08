.class Lcom/sec/internal/ims/options/ContactCache$1;
.super Ljava/lang/Object;
.source "ContactCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/ContactCache;

.field final synthetic val$isThrottle:Z


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/ContactCache;Z)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 491
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    iput-boolean p2, p0, Lcom/sec/internal/ims/options/ContactCache$1;->val$isThrottle:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setThrottleContactSync : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/sec/internal/ims/options/ContactCache$1;->val$isThrottle:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContactCache"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$000(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    iget-boolean v2, p0, Lcom/sec/internal/ims/options/ContactCache$1;->val$isThrottle:Z

    if-eq v0, v2, :cond_3

    .line 496
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0, v2}, Lcom/sec/internal/ims/options/ContactCache;->access$002(Lcom/sec/internal/ims/options/ContactCache;Z)Z

    .line 497
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$000(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$200(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 498
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$200(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 499
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 500
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$300(Lcom/sec/internal/ims/options/ContactCache;)V

    .line 502
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    const/16 v2, 0x3e8

    invoke-static {v0, v2}, Lcom/sec/internal/ims/options/ContactCache;->access$412(Lcom/sec/internal/ims/options/ContactCache;I)I

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setThrottleContactSync : Limiting, mStartIndex = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    .line 504
    invoke-static {v2}, Lcom/sec/internal/ims/options/ContactCache;->access$400(Lcom/sec/internal/ims/options/ContactCache;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 503
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    :cond_2
    const-string/jumbo v0, "setThrottleContactSync : try to resync"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 507
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v0}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    .line 508
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$1;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 511
    :cond_3
    return-void
.end method
