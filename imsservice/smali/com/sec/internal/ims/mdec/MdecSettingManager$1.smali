.class Lcom/sec/internal/ims/mdec/MdecSettingManager$1;
.super Ljava/lang/Object;
.source "MdecSettingManager.java"

# interfaces
.implements Lcom/samsung/android/cmcsetting/CmcSettingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sec/internal/ims/mdec/MdecSettingManager;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;


# direct methods
.method constructor <init>(Lcom/sec/internal/ims/mdec/MdecSettingManager;)V
    .locals 0
    .param p1, "this$0"    # Lcom/sec/internal/ims/mdec/MdecSettingManager;

    .line 28
    iput-object p1, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChangedCmcActivation()V
    .locals 2

    .line 31
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedCmcActivation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 33
    return-void
.end method

.method public onChangedCmcCallActivation()V
    .locals 2

    .line 60
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedCmcCallActivation"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 62
    return-void
.end method

.method public onChangedCmcMessageActivation()V
    .locals 0

    .line 66
    return-void
.end method

.method public onChangedDeviceInfo()V
    .locals 2

    .line 54
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedDeviceInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 56
    return-void
.end method

.method public onChangedLineInfo()V
    .locals 2

    .line 48
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedLineInfo"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecDeviceChanged()V

    .line 50
    return-void
.end method

.method public onChangedNetworkMode()V
    .locals 2

    .line 42
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedNetworkMode"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 43
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->notifyMdecNwPrefChanged()V

    .line 44
    return-void
.end method

.method public onChangedSamsungAccountInfo()V
    .locals 2

    .line 70
    const-string v0, "MdecSettingManager"

    const-string v1, "onChangedSamsungAccountInfo:"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    iget-object v0, p0, Lcom/sec/internal/ims/mdec/MdecSettingManager$1;->this$0:Lcom/sec/internal/ims/mdec/MdecSettingManager;

    invoke-static {v0}, Lcom/sec/internal/ims/mdec/MdecSettingManager;->access$000(Lcom/sec/internal/ims/mdec/MdecSettingManager;)Lcom/sec/internal/ims/mdec/MdecAccountManager;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/mdec/MdecAccountManager;->startSAService(Z)V

    .line 72
    return-void
.end method

.method public onChangedWatchActivation()V
    .locals 0

    .line 38
    return-void
.end method
