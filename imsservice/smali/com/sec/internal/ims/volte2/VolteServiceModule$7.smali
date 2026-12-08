.class Lcom/sec/internal/ims/volte2/VolteServiceModule$7;
.super Ljava/lang/Object;
.source "VolteServiceModule.java"

# interfaces
.implements Lcom/sec/epdg/EpdgManager$ConnectionListener;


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

    .line 5601
    iput-object p1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected()V
    .locals 5

    .line 5604
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tryConnectEpdgManager : connected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5606
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    iget-object v1, v1, Lcom/sec/internal/ims/volte2/VolteServiceModule;->mTelephonyManager:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    invoke-interface {v1}, Lcom/sec/internal/ims/util/os/ITelephonyManager;->getPhoneCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 5607
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1400(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Lcom/sec/epdg/EpdgManager;

    move-result-object v1

    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1300(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Lcom/sec/epdg/EpdgManager$EpdgListener;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/sec/epdg/EpdgManager;->addListenerBySim(Lcom/sec/epdg/EpdgManager$EpdgListener;I)V

    .line 5608
    iget-object v1, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    .line 5609
    invoke-static {v1}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1100(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "allow_release_wfc_before_ho"

    invoke-static {v1, v0, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v1

    .line 5610
    .local v1, "allowReleaseWfcBeforeHO":Z
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Phone#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " is allow release call "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5611
    iget-object v2, p0, Lcom/sec/internal/ims/volte2/VolteServiceModule$7;->this$0:Lcom/sec/internal/ims/volte2/VolteServiceModule;

    invoke-static {v2}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$1400(Lcom/sec/internal/ims/volte2/VolteServiceModule;)Lcom/sec/epdg/EpdgManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/sec/epdg/EpdgManager;->setReleaseCallBeforeHO(IZ)Z

    .line 5606
    .end local v1    # "allowReleaseWfcBeforeHO":Z
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 5613
    .end local v0    # "i":I
    :cond_0
    return-void
.end method

.method public onDisconnected()V
    .locals 2

    .line 5617
    invoke-static {}, Lcom/sec/internal/ims/volte2/VolteServiceModule;->access$300()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "tryConnectEpdgManager : disconnected."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5618
    return-void
.end method
