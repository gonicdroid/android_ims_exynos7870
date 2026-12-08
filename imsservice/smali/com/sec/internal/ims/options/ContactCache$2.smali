.class Lcom/sec/internal/ims/options/ContactCache$2;
.super Ljava/lang/Object;
.source "ContactCache.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/options/ContactCache;->startContactSync(Lcom/sec/internal/ims/util/Mno;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/options/ContactCache;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/options/ContactCache;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/options/ContactCache;

    .line 777
    iput-object p1, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 780
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$500(Lcom/sec/internal/ims/options/ContactCache;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ContactCache"

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 781
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$700(Lcom/sec/internal/ims/options/ContactCache;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$700(Lcom/sec/internal/ims/options/ContactCache;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    sget-object v3, Lcom/sec/internal/ims/util/Mno;->DEFAULT:Lcom/sec/internal/ims/util/Mno;

    if-ne v0, v3, :cond_0

    goto :goto_0

    .line 786
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$700(Lcom/sec/internal/ims/options/ContactCache;)Lcom/sec/internal/ims/util/Mno;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sec/internal/ims/util/Mno;->getCountryCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/sec/internal/ims/options/ContactCache;->access$502(Lcom/sec/internal/ims/options/ContactCache;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 782
    :cond_1
    :goto_0
    const-string/jumbo v0, "startContactSync: operator is unknown. bail"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 783
    iget-object v0, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v0}, Lcom/sec/internal/ims/options/ContactCache;->access$800(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 784
    return-void

    .line 789
    :cond_2
    :goto_1
    const/4 v0, 0x0

    .line 791
    .local v0, "isRefreshed":Z
    const-string/jumbo v3, "startContactSync: start caching contacts."

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$900(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    .line 795
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$1000(Lcom/sec/internal/ims/options/ContactCache;)I

    move-result v3

    const/16 v4, 0x3e8

    if-ne v3, v4, :cond_3

    .line 796
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/sec/internal/ims/options/ContactCache;->access$202(Lcom/sec/internal/ims/options/ContactCache;Z)Z

    .line 797
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v3, v4}, Lcom/sec/internal/ims/options/ContactCache;->setThrottleContactSync(Z)V

    goto :goto_2

    .line 799
    :cond_3
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/options/ContactCache;->access$202(Lcom/sec/internal/ims/options/ContactCache;Z)Z

    .line 800
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/options/ContactCache;->access$402(Lcom/sec/internal/ims/options/ContactCache;I)I

    .line 803
    :goto_2
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$800(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 805
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 806
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$100(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 807
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-virtual {v2}, Lcom/sec/internal/ims/options/ContactCache;->sendMessageContactSync()V

    goto :goto_3

    .line 811
    :cond_4
    if-nez v0, :cond_5

    .line 812
    const-string/jumbo v2, "startContactSync: removed, check removed contacts."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v2}, Lcom/sec/internal/ims/options/ContactCache;->access$1100(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v0

    goto :goto_3

    .line 814
    :cond_5
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3}, Lcom/sec/internal/ims/options/ContactCache;->access$1200(Lcom/sec/internal/ims/options/ContactCache;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 815
    iget-object v3, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v3, v2}, Lcom/sec/internal/ims/options/ContactCache;->access$1202(Lcom/sec/internal/ims/options/ContactCache;Z)Z

    .line 816
    iget-object v2, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v2}, Lcom/sec/internal/ims/options/ContactCache;->access$1100(Lcom/sec/internal/ims/options/ContactCache;)Z

    .line 820
    :cond_6
    :goto_3
    if-eqz v0, :cond_8

    .line 821
    const-string/jumbo v2, "startContactSync: Done. contact updated."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    iget-object v1, p0, Lcom/sec/internal/ims/options/ContactCache$2;->this$0:Lcom/sec/internal/ims/options/ContactCache;

    invoke-static {v1}, Lcom/sec/internal/ims/options/ContactCache;->access$1300(Lcom/sec/internal/ims/options/ContactCache;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;

    .line 823
    .local v2, "listener":Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;
    invoke-interface {v2}, Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;->onChanged()V

    .line 824
    .end local v2    # "listener":Lcom/sec/internal/ims/options/ContactCache$ContactEventListener;
    goto :goto_4

    :cond_7
    goto :goto_5

    .line 826
    :cond_8
    const-string/jumbo v2, "startContactSync: Done. contact no found."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 828
    :goto_5
    return-void
.end method
