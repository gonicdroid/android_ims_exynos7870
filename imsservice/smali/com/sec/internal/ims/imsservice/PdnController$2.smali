.class Lcom/sec/internal/ims/imsservice/PdnController$2;
.super Ljava/lang/Object;
.source "PdnController.java"

# interfaces
.implements Lcom/sec/epdg/EpdgManager$ConnectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/imsservice/PdnController;->makeEpdgConnection()Lcom/sec/epdg/EpdgManager$ConnectionListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/imsservice/PdnController;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/imsservice/PdnController;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/imsservice/PdnController;

    .line 238
    iput-object p1, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 4

    .line 241
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getEpdgManager() : mEpdgMgr is connected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    invoke-static {}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getPhoneCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 243
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$300(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/epdg/EpdgManager$EpdgListener;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/sec/epdg/EpdgManager;->addListenerBySim(Lcom/sec/epdg/EpdgManager$EpdgListener;I)V

    .line 244
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    iget-object v2, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v2}, Lcom/sec/internal/ims/imsservice/PdnController;->access$300(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/epdg/EpdgManager$EpdgListener;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/sec/epdg/EpdgManager;->addListenerBySim(Lcom/sec/epdg/EpdgManager$EpdgListener;I)V

    goto :goto_0

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    iget-object v0, v0, Lcom/sec/internal/ims/imsservice/PdnController;->mEpdgMgr:Lcom/sec/epdg/EpdgManager;

    iget-object v1, p0, Lcom/sec/internal/ims/imsservice/PdnController$2;->this$0:Lcom/sec/internal/ims/imsservice/PdnController;

    invoke-static {v1}, Lcom/sec/internal/ims/imsservice/PdnController;->access$300(Lcom/sec/internal/ims/imsservice/PdnController;)Lcom/sec/epdg/EpdgManager$EpdgListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sec/epdg/EpdgManager;->addListener(Lcom/sec/epdg/EpdgManager$EpdgListener;)V

    .line 248
    :goto_0
    return-void
.end method

.method public onDisconnected()V
    .locals 2

    .line 252
    invoke-static {}, Lcom/sec/internal/ims/imsservice/PdnController;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getEpdgManager() : mEpdgMgr is disconnected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    return-void
.end method
