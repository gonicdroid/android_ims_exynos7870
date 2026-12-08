.class Lcom/sec/internal/ims/volte2/VolteServiceModule$6;
.super Lcom/sec/epdg/EpdgManager$EpdgListener;
.source "VolteServiceModule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/volte2/VolteServiceModule;->tryConnectEpdgManager()V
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

    .line 5591
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$6;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Lcom/sec/epdg/EpdgManager$EpdgListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onEpdgReleaseCall(I)V
    .locals 3
    .param p1, "phoneId"    # I

    .line 5594
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onEpdgReleaseCall, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5595
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$6;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    const/16 v1, 0x14

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->sendMessage(Landroid/os/Message;)Z

    .line 5596
    return-void
.end method
