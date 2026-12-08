.class Lcom/sec/internal/ims/volte2/VolteServiceModule$3;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;->onImsIncomingCallEvent(Lcom/sec/internal/ims/volte2/data/IncomingCallEvent;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/volte2/VolteServiceModule;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 2536
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$3;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2539
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$3;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v0}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$800(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Lcom/sec/internal/ims/volte2/ImsCallSession;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$900(Lcom/sec/internal/ims/volte2/VolteServiceModule;Lcom/sec/internal/ims/volte2/ImsCallSession;)V

    .line 2540
    return-void
.end method
