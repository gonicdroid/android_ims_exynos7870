.class Lcom/sec/internal/ims/volte2/ImsCallSession$2;
.super Landroid/os/Handler;
.source "ImsCallSession.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/ImsCallSession;-><init>(Landroid/content/Context;Lcom/sec/ims/volte2/data/CallProfile;Lcom/sec/ims/ImsRegistration;Landroid/os/Looper;Lcom/sec/internal/ims/volte2/IVolteServiceModule;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/ImsCallSession;Landroid/os/Looper;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/ImsCallSession;
    .param p2, "x0"    # Landroid/os/Looper;

    .line 5861
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$2;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 5864
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 5865
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sec/internal/ims/util/AsyncResult;

    .line 5867
    .local v0, "result":Lcom/sec/internal/ims/util/AsyncResult;
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 5869
    :cond_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/ImsCallSession$2;->this$0:Lcom/sec/internal/ims/volte2/ImsCallSession;

    iget-object v2, v0, Lcom/sec/internal/ims/util/AsyncResult;->result:Ljava/lang/Object;

    check-cast v2, Lcom/sec/internal/ims/volte2/data/UssdEvent;

    invoke-virtual {v1, v2}, Lcom/sec/internal/ims/volte2/ImsCallSession;->onUssdEvent(Lcom/sec/internal/ims/volte2/data/UssdEvent;)V

    .line 5870
    nop

    .line 5875
    :goto_0
    return-void
.end method
