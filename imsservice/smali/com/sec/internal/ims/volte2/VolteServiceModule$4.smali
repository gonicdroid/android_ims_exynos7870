.class Lcom/sec/internal/ims/volte2/VolteServiceModule$4;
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

.field final synthetic val$incoming:Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 4510
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$4;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iput-object p2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$4;->val$incoming:Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4513
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$4;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$4;->val$incoming:Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1000(Lcom/sec/internal/ims/volte2/VolteServiceModule;Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;Z)V

    .line 4514
    return-void
.end method
