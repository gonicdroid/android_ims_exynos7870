.class Lcom/sec/internal/ims/volte2/VolteServiceModule$5;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

.field final synthetic val$event:Lcom/sec/internal/ims/volte2/data/CallStateEvent;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 4538
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$5;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iput-object p2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$5;->val$event:Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4541
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$5;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$5;->val$event:Lcom/sec/internal/ims/volte2/data/CallStateEvent;

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->onImsCallEvent(Lcom/sec/internal/ims/volte2/data/CallStateEvent;)V

    .line 4542
    return-void
.end method
